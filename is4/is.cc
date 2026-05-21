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
    return y * stride * 3 + c * stride + x;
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
            double row_c = 0.0;

            for (int x = 0; x < nx; x++) {
                const double v = data[input_index(c, x, y, nx)];

                double y_val = v - row_c;
                double t = row_sum + y_val;
                row_c = (t - row_sum) - y_val;
                row_sum = t;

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
    int n_inner = hx * hy;
    int n_outer = n_total - n_inner;

    const __m512d n_inner_v = _mm512_set1_pd(1.0 / (double)n_inner);
    const __m512d n_outer_v = _mm512_set1_pd(1.0 / (double)n_outer);

    const double coeff1 =
        (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);

    double coeff2[3];
    for (int c = 0; c < 3; c++) {
        coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
    }
    double coeff3 = 0.0;
    if (n_outer != 0) {
        for (int c = 0; c < 3; c++) {
            coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
        }
    }

    const __m512d coeff1_v = _mm512_set1_pd(coeff1);
    const __m512d coeff2_v[3] = {
        _mm512_set1_pd(coeff2[0]),
        _mm512_set1_pd(coeff2[1]),
        _mm512_set1_pd(coeff2[2])
    };
    const __m512d coeff3_v = _mm512_set1_pd(coeff3);

    for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
        int x1 = x0 + hx;
        __m512d error = coeff3_v;
        for (int c = 0; c < 3; c++) {
            const __m512d br = _mm512_loadu_pd(sum + index(c, x1, y1, stride));
            const __m512d tr = _mm512_loadu_pd(sum + index(c, x1, y0, stride));
            const __m512d bl = _mm512_load_pd(sum + index(c, x0, y1, stride));
            const __m512d tl = _mm512_load_pd(sum + index(c, x0, y0, stride));
            const __m512d left = _mm512_sub_pd(bl, tl);
            const __m512d right = _mm512_sub_pd(br, tr);

            __m512d inner = _mm512_sub_pd(right, left);
            __m512d channel_error =
                _mm512_add_pd(coeff2_v[c], _mm512_mul_pd(coeff1_v, inner));
            error = _mm512_fmadd_pd(channel_error, inner, error);
        }

        __mmask8 better = _mm512_cmp_pd_mask(error, min_err, _CMP_LT_OQ)
            & mask_first_n(std::clamp(nx - x0 - hx + 1, 0, 8));
        min_err = _mm512_mask_mov_pd(min_err, better, error);

        __m512i bounds = _mm512_setr_epi32(
            x0 + 0,
            x1 + 0,
            x0 + 1,
            x1 + 1,
            x0 + 2,
            x1 + 2,
            x0 + 3,
            x1 + 3,
            x0 + 4,
            x1 + 4,
            x0 + 5,
            x1 + 5,
            x0 + 6,
            x1 + 6,
            x0 + 7,
            x1 + 7
        );
        __mmask16 better_wide = _pdep_u32(better, 0x5555) * 3;
        min_bounds = _mm512_mask_mov_epi32(min_bounds, better_wide, bounds);
    }
}

Result segment(int ny, int nx, const float *data) {
    Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};

    int stride = roundUpToMultiple(nx + 8, 8);

    double *sum = static_cast<double *>(
        std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
    );
    std::memset(sum, 0, 3 * stride * (ny + 1) * sizeof(double));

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

                for (int hx = 1; hx <= nx; hx++) {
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
                _mm512_store_epi32(lane_bounds, min_bounds_v);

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
