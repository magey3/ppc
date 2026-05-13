#include <immintrin.h>
#include <omp.h>

#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <limits>

struct Result {
    int y0;
    int x0;
    int y1;
    int x1;
    float outer[3];
    float inner[3];
};

unsigned int roundUpToMultiple(unsigned int value, unsigned int multiple) {
    return ((value + multiple - 1) / multiple) * multiple;
}

int input_index(int c, int x, int y, int nx) {
    return c + 3 * x + 3 * y * nx;
}

int index(int c, int x, int y, int stride) {
    return y * stride + c * 8 + x / 8 * 24 + x % 8;
}

static inline __mmask8 mask_first_n(unsigned int n) {
    n = (n > 8) ? 8 : n;
    return (__mmask8)((1u << n) - 1);
}

void prefix_sums(int ny, int nx, int stride, const float *data, double *sum) {
#pragma omp parallel for schedule(static)
    for (int c = 0; c < 3; c++) {
        for (int y = 0; y < ny; y++) {
            double row_sum = 0.0;
            for (int x = 0; x < nx; x++) {
                const double v = data[input_index(c, x, y, nx)];
                row_sum += v;
                double above = sum[index(c, x + 1, y, stride)];
                sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
            }
        }
    }
}

static inline void kernel(
    const double *sum,
    int x_begin,
    int x_end,
    int hx,
    int y0,
    int y1,
    int stride,
    int n_total,
    int nx,
    __m512d &min_err,
    __m512i &min_bounds,
    double *sum_total
) {
    const int hy = y1 - y0;
    const __m512d vhy = _mm512_set1_pd((double)hy);
    const __m512d vn_total = _mm512_set1_pd((double)n_total);
    const __m512d lane_idx =
        _mm512_setr_pd(0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0);
    const __m512d vzero = _mm512_setzero_pd();

    for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
        const int x1_base = x0 + hx;

        // Eight separate registers — no stack array
        __m512d err0 = _mm512_setzero_pd();
        __m512d err1 = _mm512_setzero_pd();
        __m512d err2 = _mm512_setzero_pd();
        __m512d err3 = _mm512_setzero_pd();
        __m512d err4 = _mm512_setzero_pd();
        __m512d err5 = _mm512_setzero_pd();
        __m512d err6 = _mm512_setzero_pd();
        __m512d err7 = _mm512_setzero_pd();

        for (int c = 0; c < 3; c++) {
            const __m512d bl = _mm512_load_pd(sum + index(c, x0, y1, stride));
            const __m512d tl = _mm512_load_pd(sum + index(c, x0, y0, stride));
            const __m512d left = _mm512_sub_pd(bl, tl);

            for (int k = 0; k < 8; k++) {
                const int x1 = x1_base + k;
                if (x1 > nx)
                    continue;  // safe early exit for right edge

                const double br_val = sum[index(c, x1, y1, stride)];
                const double tr_val = sum[index(c, x1, y0, stride)];
                const __m512d right = _mm512_set1_pd(br_val - tr_val);
                const __m512d inner = _mm512_sub_pd(right, left);

                const __m512d width =
                    _mm512_sub_pd(_mm512_set1_pd((double)(hx + k)), lane_idx);
                const __m512d n_inner = _mm512_mul_pd(vhy, width);
                const __m512d n_outer = _mm512_sub_pd(vn_total, n_inner);

                __m512d e = _mm512_fnmadd_pd(
                    inner,
                    _mm512_div_pd(inner, n_inner),
                    (k == 0       ? err0
                         : k == 1 ? err1
                         : k == 2 ? err2
                         : k == 3 ? err3
                         : k == 4 ? err4
                         : k == 5 ? err5
                         : k == 6 ? err6
                                  : err7)
                );

                __mmask8 has_outer =
                    _mm512_cmp_pd_mask(n_outer, vzero, _CMP_GT_OQ);
                const __m512d outer =
                    _mm512_sub_pd(_mm512_set1_pd(sum_total[c]), inner);
                const __m512d outer_term =
                    _mm512_div_pd(_mm512_mul_pd(outer, outer), n_outer);
                e = _mm512_mask_sub_pd(e, has_outer, e, outer_term);

                switch (k) {
                    case 0:
                        err0 = e;
                        break;
                    case 1:
                        err1 = e;
                        break;
                    case 2:
                        err2 = e;
                        break;
                    case 3:
                        err3 = e;
                        break;
                    case 4:
                        err4 = e;
                        break;
                    case 5:
                        err5 = e;
                        break;
                    case 6:
                        err6 = e;
                        break;
                    case 7:
                        err7 = e;
                        break;
                }
            }
        }

        __m512i packed = _mm512_setr_epi32(
            x0 + 0,
            x1_base,
            x0 + 1,
            x1_base,
            x0 + 2,
            x1_base,
            x0 + 3,
            x1_base,
            x0 + 4,
            x1_base,
            x0 + 5,
            x1_base,
            x0 + 6,
            x1_base,
            x0 + 7,
            x1_base
        );

        const __mmask16 x1_mask = 0xAAAA;

        __m512d errs[8] = {err0, err1, err2, err3, err4, err5, err6, err7};

        for (int k = 0; k < 8; k++) {
            __mmask8 better = _mm512_cmp_pd_mask(errs[k], min_err, _CMP_LT_OQ);
            __mmask8 valid = 0;
            if (x1_base + k <= nx) {
                valid = mask_first_n(static_cast<unsigned int>(hx + k));
            }
            __mmask8 mask = better & valid;

            min_err = _mm512_mask_mov_pd(min_err, mask, errs[k]);

            uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
            __mmask16 pair_mask = (__mmask16)(e | (e << 1));
            min_bounds = _mm512_mask_mov_epi32(min_bounds, pair_mask, packed);

            packed = _mm512_mask_add_epi32(
                packed,
                x1_mask,
                packed,
                _mm512_set1_epi32(1)
            );
        }
    }
}

Result segment(int ny, int nx, const float *data) {
    Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};

    int stride = roundUpToMultiple(3 * (nx + 8), 24);

    double *sum = static_cast<double *>(
        std::aligned_alloc(64, stride * (ny + 1) * sizeof(double))
    );
    std::memset(sum, 0, stride * (ny + 1) * sizeof(double));

    prefix_sums(ny, nx, stride, data, sum);

    double sum_total[3];
    for (int c = 0; c < 3; c++) {
        sum_total[c] = sum[index(c, nx, ny, stride)];
    }

    double global_best_err = std::numeric_limits<double>::infinity();

#pragma omp parallel
    {
        double best_err = std::numeric_limits<double>::infinity();
        int best_x0 = -1;
        int best_y0 = -1;
        int best_x1 = -1;
        int best_y1 = -1;

#pragma omp for schedule(static)
        for (int hy = 1; hy <= ny; ++hy) {
            for (int y0 = 0; y0 + hy <= ny; ++y0) {
                const int y1 = y0 + hy;
                const int n_total = nx * ny;

                __m512d min_err_v =
                    _mm512_set1_pd(std::numeric_limits<double>::infinity());
                __m512i min_bounds_v = _mm512_set1_epi32(-1);

                for (int hx = 0; hx <= nx; hx += 8) {
                    kernel(
                        sum,
                        0,
                        nx,
                        hx,
                        y0,
                        y1,
                        stride,
                        n_total,
                        nx,
                        min_err_v,
                        min_bounds_v,
                        sum_total
                    );
                }

                alignas(64) double lane_err[8];
                alignas(64) int lane_bounds[16];
                _mm512_store_pd(lane_err, min_err_v);
                _mm512_store_si512(
                    reinterpret_cast<__m512i *>(lane_bounds),
                    min_bounds_v
                );

                for (int i = 0; i < 8; ++i) {
                    if (lane_err[i] < best_err) {
                        best_err = lane_err[i];
                        best_x0 = lane_bounds[2 * i + 0];
                        best_x1 = lane_bounds[2 * i + 1];
                        best_y0 = y0;
                        best_y1 = y1;
                    }
                }
            }
        }

#pragma omp critical
        {
            if (best_err < global_best_err) {
                global_best_err = best_err;
                result.x0 = best_x0;
                result.y0 = best_y0;
                result.x1 = best_x1;
                result.y1 = best_y1;
            }
        }
    }

    for (int c = 0; c < 3; c++) {
        const int hx = result.x1 - result.x0;
        const int hy = result.y1 - result.y0;

        const double n_inner = hx * hy;
        const double n_outer = nx * ny - n_inner;

        const double br = sum[index(c, result.x1, result.y1, stride)];
        const double bl = sum[index(c, result.x0, result.y1, stride)];
        const double tr = sum[index(c, result.x1, result.y0, stride)];
        const double tl = sum[index(c, result.x0, result.y0, stride)];

        const double sum_inner = (br + tl) - (tr + bl);
        const double sum_outer = sum_total[c] - sum_inner;

        result.inner[c] = sum_inner / n_inner;
        result.outer[c] = sum_outer / n_outer;
    }

    std::free(sum);
    return result;
}
