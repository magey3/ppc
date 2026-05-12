#include <immintrin.h>
#include <omp.h>

#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <new>

struct Result {
    int y0;
    int x0;
    int y1;
    int x1;
    float outer[3];
    float inner[3];
};

static inline int input_index(int c, int x, int y, int nx) {
    return c + 3 * x + 3 * nx * y;
}

static inline int padded_stride_64(int nx) {
    constexpr int doubles_per_64b = 64 / sizeof(double);
    return ((nx + doubles_per_64b - 1) / doubles_per_64b) * doubles_per_64b;
}

static inline double *alloc_aligned_plane(int rows, int stride) {
    const std::size_t elems =
        static_cast<std::size_t>(rows) * static_cast<std::size_t>(stride);
    const std::size_t bytes = elems * sizeof(double);

    void *ptr = std::aligned_alloc(64, bytes);
    if (!ptr) {
        throw std::bad_alloc {};
    }

    std::memset(ptr, 0, bytes);
    return static_cast<double *>(ptr);
}

// Border-padded integral image:
// plane[y * stride + x], with
//   0 <= y <= ny
//   0 <= x <= nx
// row 0 and col 0 are zero.
void prefix_sums_bordered(
    int ny,
    int nx,
    int stride,
    const float *data,
    double *sum[3],
    double *square_sum[3]
) {
#pragma omp parallel for schedule(static)
    for (int c = 0; c < 3; ++c) {
        for (int y = 1; y <= ny; ++y) {
            double row_sum = 0.0;
            double row_sq_sum = 0.0;

            double *sum_row = sum[c] + static_cast<std::size_t>(y) * stride;
            double *sq_row =
                square_sum[c] + static_cast<std::size_t>(y) * stride;

            const double *sum_prev =
                sum[c] + static_cast<std::size_t>(y - 1) * stride;
            const double *sq_prev =
                square_sum[c] + static_cast<std::size_t>(y - 1) * stride;

            for (int x = 1; x <= nx; ++x) {
                const double v = data[input_index(c, x - 1, y - 1, nx)];
                row_sum += v;
                row_sq_sum += v * v;

                sum_row[x] = sum_prev[x] + row_sum;
                sq_row[x] = sq_prev[x] + row_sq_sum;
            }
        }
    }
}

static inline double
get_rect(const double *plane, int stride, int x0, int y0, int x1, int y1) {
    return plane[static_cast<std::size_t>(y1) * stride + x1]
        - plane[static_cast<std::size_t>(y1) * stride + x0]
        - plane[static_cast<std::size_t>(y0) * stride + x1]
        + plane[static_cast<std::size_t>(y0) * stride + x0];
}

static inline bool better_result(
    double err,
    int y0,
    int x0,
    int y1,
    int x1,
    double best_err,
    const Result &best
) {
    if (err < best_err) {
        return true;
    }
    if (err > best_err) {
        return false;
    }
    if (y0 != best.y0) {
        return y0 < best.y0;
    }
    if (x0 != best.x0) {
        return x0 < best.x0;
    }
    if (y1 != best.y1) {
        return y1 < best.y1;
    }
    return x1 < best.x1;
}

static inline __m512i iota_epi64(std::int64_t base) {
    return _mm512_setr_epi64(
        base + 0,
        base + 1,
        base + 2,
        base + 3,
        base + 4,
        base + 5,
        base + 6,
        base + 7
    );
}

static inline void consider_scalar_candidate(
    int x0,
    int y0,
    int x1,
    int y1,
    double *const sum[3],
    double *const square_sum[3],
    int stride,
    const double sum_total[3],
    const double square_sum_total[3],
    int n_inner,
    int n_outer,
    double &best_error,
    Result &best
) {
    double err = 0.0;

    for (int c = 0; c < 3; ++c) {
        const double sum_inner = get_rect(sum[c], stride, x0, y0, x1, y1);
        const double square_sum_inner =
            get_rect(square_sum[c], stride, x0, y0, x1, y1);

        const double sse_inner = square_sum_inner
            - (sum_inner * sum_inner) / static_cast<double>(n_inner);

        double sse_outer = 0.0;
        if (n_outer > 0) {
            const double sum_outer = sum_total[c] - sum_inner;
            const double square_sum_outer =
                square_sum_total[c] - square_sum_inner;

            sse_outer = square_sum_outer
                - (sum_outer * sum_outer) / static_cast<double>(n_outer);
        }

        err += sse_inner + sse_outer;
    }

    if (better_result(err, y0, x0, y1, x1, best_error, best)) {
        best_error = err;
        best.x0 = x0;
        best.y0 = y0;
        best.x1 = x1;
        best.y1 = y1;
    }
}

static inline void fill_result_colors(
    Result &result,
    double *const sum[3],
    int stride,
    const double sum_total[3],
    int n_pixels
) {
    const int width = result.x1 - result.x0;
    const int height = result.y1 - result.y0;
    const int n_inner = width * height;

    if (n_inner <= 0 || n_pixels <= 0) {
        std::memset(result.inner, 0, sizeof(result.inner));
        std::memset(result.outer, 0, sizeof(result.outer));
        return;
    }

    const int n_outer = n_pixels - n_inner;

    for (int c = 0; c < 3; ++c) {
        const double sum_inner = get_rect(
            sum[c],
            stride,
            result.x0,
            result.y0,
            result.x1,
            result.y1
        );

        result.inner[c] =
            static_cast<float>(sum_inner / static_cast<double>(n_inner));

        if (n_outer > 0) {
            const double sum_outer = sum_total[c] - sum_inner;
            result.outer[c] =
                static_cast<float>(sum_outer / static_cast<double>(n_outer));
        } else {
            result.outer[c] = 0.0f;
        }
    }
}

Result segment(int ny, int nx, const float *data) {
    Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
    double best_error = std::numeric_limits<double>::infinity();

    const int stride = padded_stride_64(nx + 1);
    const int rows = ny + 1;

    double *sum[3] = {nullptr, nullptr, nullptr};
    double *square_sum[3] = {nullptr, nullptr, nullptr};

    try {
        for (int c = 0; c < 3; ++c) {
            sum[c] = alloc_aligned_plane(rows, stride);
            square_sum[c] = alloc_aligned_plane(rows, stride);
        }
    } catch (...) {
        for (int c = 0; c < 3; ++c) {
            std::free(sum[c]);
            std::free(square_sum[c]);
        }
        throw;
    }

    prefix_sums_bordered(ny, nx, stride, data, sum, square_sum);

    double sum_total[3];
    double square_sum_total[3];
    for (int c = 0; c < 3; ++c) {
        sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
        square_sum_total[c] =
            square_sum[c][static_cast<std::size_t>(ny) * stride + nx];
    }

    const int n_pixels = nx * ny;

#pragma omp parallel
    {
        const __m512d v_zero = _mm512_setzero_pd();
        const __m512d v_one = _mm512_set1_pd(1.0);

        const __m512d sum_total_v0 = _mm512_set1_pd(sum_total[0]);
        const __m512d sum_total_v1 = _mm512_set1_pd(sum_total[1]);
        const __m512d sum_total_v2 = _mm512_set1_pd(sum_total[2]);

        const __m512d square_sum_total_v0 = _mm512_set1_pd(square_sum_total[0]);
        const __m512d square_sum_total_v1 = _mm512_set1_pd(square_sum_total[1]);
        const __m512d square_sum_total_v2 = _mm512_set1_pd(square_sum_total[2]);

        double thread_best_error = std::numeric_limits<double>::infinity();
        Result thread_best {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};

        alignas(64) double row_best_err_arr[8];
        alignas(64) std::int64_t row_best_x0_arr[8];

#pragma omp for schedule(dynamic)
        for (int hy = 1; hy <= ny; ++hy) {
            for (int hx = 1; hx <= nx; ++hx) {
                const int n_inner = hx * hy;
                const int n_outer = n_pixels - n_inner;
                const bool has_outer = (n_outer > 0);

                const __m512d v_inv_n_inner = _mm512_div_pd(
                    v_one,
                    _mm512_set1_pd(static_cast<double>(n_inner))
                );
                const __m512d v_inv_n_outer = has_outer
                    ? _mm512_div_pd(
                          v_one,
                          _mm512_set1_pd(static_cast<double>(n_outer))
                      )
                    : v_zero;

                for (int y0 = 0; y0 + hy <= ny; ++y0) {
                    const int y1 = y0 + hy;
                    const int x_limit = nx - hx + 1;

                    __m512d v_row_best_err =
                        _mm512_set1_pd(std::numeric_limits<double>::infinity());
                    __m512i v_row_best_x0 = _mm512_setzero_si512();

                    int x0 = 0;

                    const double *sum0_row_y1 =
                        sum[0] + static_cast<std::size_t>(y1) * stride;
                    const double *sum0_row_y0 =
                        sum[0] + static_cast<std::size_t>(y0) * stride;
                    const double *sq0_row_y1 =
                        square_sum[0] + static_cast<std::size_t>(y1) * stride;
                    const double *sq0_row_y0 =
                        square_sum[0] + static_cast<std::size_t>(y0) * stride;

                    const double *sum1_row_y1 =
                        sum[1] + static_cast<std::size_t>(y1) * stride;
                    const double *sum1_row_y0 =
                        sum[1] + static_cast<std::size_t>(y0) * stride;
                    const double *sq1_row_y1 =
                        square_sum[1] + static_cast<std::size_t>(y1) * stride;
                    const double *sq1_row_y0 =
                        square_sum[1] + static_cast<std::size_t>(y0) * stride;

                    const double *sum2_row_y1 =
                        sum[2] + static_cast<std::size_t>(y1) * stride;
                    const double *sum2_row_y0 =
                        sum[2] + static_cast<std::size_t>(y0) * stride;
                    const double *sq2_row_y1 =
                        square_sum[2] + static_cast<std::size_t>(y1) * stride;
                    const double *sq2_row_y0 =
                        square_sum[2] + static_cast<std::size_t>(y0) * stride;

                    for (; x0 + 7 < x_limit; x0 += 8) {
                        __m512d err = v_zero;
                        const __m512i v_x0 =
                            iota_epi64(static_cast<std::int64_t>(x0));

                        {
                            const __m512d br_s =
                                _mm512_loadu_pd(sum0_row_y1 + (x0 + hx));
                            const __m512d bl_s =
                                _mm512_loadu_pd(sum0_row_y1 + x0);
                            const __m512d tr_s =
                                _mm512_loadu_pd(sum0_row_y0 + (x0 + hx));
                            const __m512d tl_s =
                                _mm512_loadu_pd(sum0_row_y0 + x0);

                            const __m512d sum_inner = _mm512_add_pd(
                                _mm512_sub_pd(br_s, bl_s),
                                _mm512_sub_pd(tl_s, tr_s)
                            );

                            const __m512d br_ss =
                                _mm512_loadu_pd(sq0_row_y1 + (x0 + hx));
                            const __m512d bl_ss =
                                _mm512_loadu_pd(sq0_row_y1 + x0);
                            const __m512d tr_ss =
                                _mm512_loadu_pd(sq0_row_y0 + (x0 + hx));
                            const __m512d tl_ss =
                                _mm512_loadu_pd(sq0_row_y0 + x0);

                            const __m512d square_sum_inner = _mm512_add_pd(
                                _mm512_sub_pd(br_ss, bl_ss),
                                _mm512_sub_pd(tl_ss, tr_ss)
                            );

                            const __m512d mean_inner =
                                _mm512_mul_pd(sum_inner, v_inv_n_inner);

                            __m512d chan_err = _mm512_fnmadd_pd(
                                mean_inner,
                                sum_inner,
                                square_sum_inner
                            );

                            if (has_outer) {
                                const __m512d sum_outer =
                                    _mm512_sub_pd(sum_total_v0, sum_inner);
                                const __m512d square_sum_outer = _mm512_sub_pd(
                                    square_sum_total_v0,
                                    square_sum_inner
                                );
                                const __m512d mean_outer =
                                    _mm512_mul_pd(sum_outer, v_inv_n_outer);

                                chan_err = _mm512_add_pd(
                                    chan_err,
                                    _mm512_fnmadd_pd(
                                        mean_outer,
                                        sum_outer,
                                        square_sum_outer
                                    )
                                );
                            }

                            err = _mm512_add_pd(err, chan_err);
                        }

                        {
                            const __m512d br_s =
                                _mm512_loadu_pd(sum1_row_y1 + (x0 + hx));
                            const __m512d bl_s =
                                _mm512_loadu_pd(sum1_row_y1 + x0);
                            const __m512d tr_s =
                                _mm512_loadu_pd(sum1_row_y0 + (x0 + hx));
                            const __m512d tl_s =
                                _mm512_loadu_pd(sum1_row_y0 + x0);

                            const __m512d sum_inner = _mm512_add_pd(
                                _mm512_sub_pd(br_s, bl_s),
                                _mm512_sub_pd(tl_s, tr_s)
                            );

                            const __m512d br_ss =
                                _mm512_loadu_pd(sq1_row_y1 + (x0 + hx));
                            const __m512d bl_ss =
                                _mm512_loadu_pd(sq1_row_y1 + x0);
                            const __m512d tr_ss =
                                _mm512_loadu_pd(sq1_row_y0 + (x0 + hx));
                            const __m512d tl_ss =
                                _mm512_loadu_pd(sq1_row_y0 + x0);

                            const __m512d square_sum_inner = _mm512_add_pd(
                                _mm512_sub_pd(br_ss, bl_ss),
                                _mm512_sub_pd(tl_ss, tr_ss)
                            );

                            const __m512d mean_inner =
                                _mm512_mul_pd(sum_inner, v_inv_n_inner);

                            __m512d chan_err = _mm512_fnmadd_pd(
                                mean_inner,
                                sum_inner,
                                square_sum_inner
                            );

                            if (has_outer) {
                                const __m512d sum_outer =
                                    _mm512_sub_pd(sum_total_v1, sum_inner);
                                const __m512d square_sum_outer = _mm512_sub_pd(
                                    square_sum_total_v1,
                                    square_sum_inner
                                );
                                const __m512d mean_outer =
                                    _mm512_mul_pd(sum_outer, v_inv_n_outer);

                                chan_err = _mm512_add_pd(
                                    chan_err,
                                    _mm512_fnmadd_pd(
                                        mean_outer,
                                        sum_outer,
                                        square_sum_outer
                                    )
                                );
                            }

                            err = _mm512_add_pd(err, chan_err);
                        }

                        {
                            const __m512d br_s =
                                _mm512_loadu_pd(sum2_row_y1 + (x0 + hx));
                            const __m512d bl_s =
                                _mm512_loadu_pd(sum2_row_y1 + x0);
                            const __m512d tr_s =
                                _mm512_loadu_pd(sum2_row_y0 + (x0 + hx));
                            const __m512d tl_s =
                                _mm512_loadu_pd(sum2_row_y0 + x0);

                            const __m512d sum_inner = _mm512_add_pd(
                                _mm512_sub_pd(br_s, bl_s),
                                _mm512_sub_pd(tl_s, tr_s)
                            );

                            const __m512d br_ss =
                                _mm512_loadu_pd(sq2_row_y1 + (x0 + hx));
                            const __m512d bl_ss =
                                _mm512_loadu_pd(sq2_row_y1 + x0);
                            const __m512d tr_ss =
                                _mm512_loadu_pd(sq2_row_y0 + (x0 + hx));
                            const __m512d tl_ss =
                                _mm512_loadu_pd(sq2_row_y0 + x0);

                            const __m512d square_sum_inner = _mm512_add_pd(
                                _mm512_sub_pd(br_ss, bl_ss),
                                _mm512_sub_pd(tl_ss, tr_ss)
                            );

                            const __m512d mean_inner =
                                _mm512_mul_pd(sum_inner, v_inv_n_inner);

                            __m512d chan_err = _mm512_fnmadd_pd(
                                mean_inner,
                                sum_inner,
                                square_sum_inner
                            );

                            if (has_outer) {
                                const __m512d sum_outer =
                                    _mm512_sub_pd(sum_total_v2, sum_inner);
                                const __m512d square_sum_outer = _mm512_sub_pd(
                                    square_sum_total_v2,
                                    square_sum_inner
                                );
                                const __m512d mean_outer =
                                    _mm512_mul_pd(sum_outer, v_inv_n_outer);

                                chan_err = _mm512_add_pd(
                                    chan_err,
                                    _mm512_fnmadd_pd(
                                        mean_outer,
                                        sum_outer,
                                        square_sum_outer
                                    )
                                );
                            }

                            err = _mm512_add_pd(err, chan_err);
                        }

                        const __mmask8 m =
                            _mm512_cmplt_pd_mask(err, v_row_best_err);

                        v_row_best_err =
                            _mm512_mask_mov_pd(v_row_best_err, m, err);
                        v_row_best_x0 =
                            _mm512_mask_mov_epi64(v_row_best_x0, m, v_x0);
                    }

                    _mm512_store_pd(row_best_err_arr, v_row_best_err);
                    _mm512_store_si512(row_best_x0_arr, v_row_best_x0);

                    for (int lane = 0; lane < 8; ++lane) {
                        const int cand_x0 =
                            static_cast<int>(row_best_x0_arr[lane]);
                        const int cand_x1 = cand_x0 + hx;

                        if (better_result(
                                row_best_err_arr[lane],
                                y0,
                                cand_x0,
                                y1,
                                cand_x1,
                                thread_best_error,
                                thread_best
                            )) {
                            thread_best_error = row_best_err_arr[lane];
                            thread_best.x0 = cand_x0;
                            thread_best.y0 = y0;
                            thread_best.x1 = cand_x1;
                            thread_best.y1 = y1;
                        }
                    }

                    for (; x0 < x_limit; ++x0) {
                        consider_scalar_candidate(
                            x0,
                            y0,
                            x0 + hx,
                            y1,
                            sum,
                            square_sum,
                            stride,
                            sum_total,
                            square_sum_total,
                            n_inner,
                            n_outer,
                            thread_best_error,
                            thread_best
                        );
                    }
                }
            }
        }

#pragma omp critical
        {
            if (better_result(
                    thread_best_error,
                    thread_best.y0,
                    thread_best.x0,
                    thread_best.y1,
                    thread_best.x1,
                    best_error,
                    result
                )) {
                best_error = thread_best_error;
                result = thread_best;
            }
        }
    }

    fill_result_colors(result, sum, stride, sum_total, n_pixels);

    for (int c = 0; c < 3; ++c) {
        std::free(sum[c]);
        std::free(square_sum[c]);
    }

    return result;
}
