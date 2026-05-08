#include <immintrin.h>
#include <omp.h>

#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <vector>

/*
This is the function you need to implement. Quick reference:
- input rows: 0 <= y < ny
- input columns: 0 <= x < nx
- element at row y and column x is stored in data[x + y*nx]
- correlation between rows i and row j has to be stored in
  result[i + j*ny]
- only parts with 0 <= j <= i < ny need to be filled
*/

static inline double row_dot_range(
    int i,
    int j,
    int row_stride,
    const double *normalized,
    int k_begin,
    int k_end
) {
    const double *pi = normalized + (size_t)i * row_stride;
    const double *pj = normalized + (size_t)j * row_stride;

    __m512d acc = _mm512_setzero_pd();

    int k = k_begin;
    for (; k + 7 < k_end; k += 8) {
        __m512d di = _mm512_load_pd(pi + k);
        __m512d dj = _mm512_load_pd(pj + k);
        acc = _mm512_fmadd_pd(di, dj, acc);
    }

    double res = _mm512_reduce_add_pd(acc);
    for (; k < k_end; ++k) {
        res += pi[k] * pj[k];
    }

    return res;
}

static inline void accumulate_1x8_block(
    int row_stride,
    const double *normalized,
    int ii,
    int jj,
    int k_begin,
    int k_end,
    double *acc,
    int acc_ld
) {
    for (int k = k_begin; k < k_end; k += 8) {
        __m512d di = _mm512_load_pd(normalized + i * row_stride + k);
        __m512d dj = _mm512_load_pd(normalized + j * row_stride + k);
    }
}

static inline void accumulate_4x4_block(
    int row_stride,
    const double *normalized,
    int ii,
    int jj,
    int k_begin,
    int k_end,
    double *acc,
    int acc_ld
) {
    __m512d acc00 = _mm512_setzero_pd();
    __m512d acc01 = _mm512_setzero_pd();
    __m512d acc02 = _mm512_setzero_pd();
    __m512d acc03 = _mm512_setzero_pd();

    __m512d acc10 = _mm512_setzero_pd();
    __m512d acc11 = _mm512_setzero_pd();
    __m512d acc12 = _mm512_setzero_pd();
    __m512d acc13 = _mm512_setzero_pd();

    __m512d acc20 = _mm512_setzero_pd();
    __m512d acc21 = _mm512_setzero_pd();
    __m512d acc22 = _mm512_setzero_pd();
    __m512d acc23 = _mm512_setzero_pd();

    __m512d acc30 = _mm512_setzero_pd();
    __m512d acc31 = _mm512_setzero_pd();
    __m512d acc32 = _mm512_setzero_pd();
    __m512d acc33 = _mm512_setzero_pd();

    const double *r0 = normalized + (size_t)(ii + 0) * row_stride;
    const double *r1 = normalized + (size_t)(ii + 1) * row_stride;
    const double *r2 = normalized + (size_t)(ii + 2) * row_stride;
    const double *r3 = normalized + (size_t)(ii + 3) * row_stride;

    const double *c0 = normalized + (size_t)(jj + 0) * row_stride;
    const double *c1 = normalized + (size_t)(jj + 1) * row_stride;
    const double *c2 = normalized + (size_t)(jj + 2) * row_stride;
    const double *c3 = normalized + (size_t)(jj + 3) * row_stride;

    int k = k_begin;
    for (; k + 7 < k_end; k += 8) {
        __m512d di0 = _mm512_load_pd(r0 + k);
        __m512d di1 = _mm512_load_pd(r1 + k);
        __m512d di2 = _mm512_load_pd(r2 + k);
        __m512d di3 = _mm512_load_pd(r3 + k);

        __m512d dj0 = _mm512_load_pd(c0 + k);
        __m512d dj1 = _mm512_load_pd(c1 + k);
        __m512d dj2 = _mm512_load_pd(c2 + k);
        __m512d dj3 = _mm512_load_pd(c3 + k);

        acc00 = _mm512_fmadd_pd(di0, dj0, acc00);
        acc01 = _mm512_fmadd_pd(di0, dj1, acc01);
        acc02 = _mm512_fmadd_pd(di0, dj2, acc02);
        acc03 = _mm512_fmadd_pd(di0, dj3, acc03);

        acc10 = _mm512_fmadd_pd(di1, dj0, acc10);
        acc11 = _mm512_fmadd_pd(di1, dj1, acc11);
        acc12 = _mm512_fmadd_pd(di1, dj2, acc12);
        acc13 = _mm512_fmadd_pd(di1, dj3, acc13);

        acc20 = _mm512_fmadd_pd(di2, dj0, acc20);
        acc21 = _mm512_fmadd_pd(di2, dj1, acc21);
        acc22 = _mm512_fmadd_pd(di2, dj2, acc22);
        acc23 = _mm512_fmadd_pd(di2, dj3, acc23);

        acc30 = _mm512_fmadd_pd(di3, dj0, acc30);
        acc31 = _mm512_fmadd_pd(di3, dj1, acc31);
        acc32 = _mm512_fmadd_pd(di3, dj2, acc32);
        acc33 = _mm512_fmadd_pd(di3, dj3, acc33);
    }

    double s00 = 0.0, s01 = 0.0, s02 = 0.0, s03 = 0.0;
    double s10 = 0.0, s11 = 0.0, s12 = 0.0, s13 = 0.0;
    double s20 = 0.0, s21 = 0.0, s22 = 0.0, s23 = 0.0;
    double s30 = 0.0, s31 = 0.0, s32 = 0.0, s33 = 0.0;

    for (; k < k_end; ++k) {
        double vi0 = r0[k];
        double vi1 = r1[k];
        double vi2 = r2[k];
        double vi3 = r3[k];

        double vj0 = c0[k];
        double vj1 = c1[k];
        double vj2 = c2[k];
        double vj3 = c3[k];

        s00 += vi0 * vj0;
        s01 += vi0 * vj1;
        s02 += vi0 * vj2;
        s03 += vi0 * vj3;

        s10 += vi1 * vj0;
        s11 += vi1 * vj1;
        s12 += vi1 * vj2;
        s13 += vi1 * vj3;

        s20 += vi2 * vj0;
        s21 += vi2 * vj1;
        s22 += vi2 * vj2;
        s23 += vi2 * vj3;

        s30 += vi3 * vj0;
        s31 += vi3 * vj1;
        s32 += vi3 * vj2;
        s33 += vi3 * vj3;
    }

    acc[0 * acc_ld + 0] += _mm512_reduce_add_pd(acc00) + s00;
    acc[0 * acc_ld + 1] += _mm512_reduce_add_pd(acc01) + s01;
    acc[0 * acc_ld + 2] += _mm512_reduce_add_pd(acc02) + s02;
    acc[0 * acc_ld + 3] += _mm512_reduce_add_pd(acc03) + s03;

    acc[1 * acc_ld + 0] += _mm512_reduce_add_pd(acc10) + s10;
    acc[1 * acc_ld + 1] += _mm512_reduce_add_pd(acc11) + s11;
    acc[1 * acc_ld + 2] += _mm512_reduce_add_pd(acc12) + s12;
    acc[1 * acc_ld + 3] += _mm512_reduce_add_pd(acc13) + s13;

    acc[2 * acc_ld + 0] += _mm512_reduce_add_pd(acc20) + s20;
    acc[2 * acc_ld + 1] += _mm512_reduce_add_pd(acc21) + s21;
    acc[2 * acc_ld + 2] += _mm512_reduce_add_pd(acc22) + s22;
    acc[2 * acc_ld + 3] += _mm512_reduce_add_pd(acc23) + s23;

    acc[3 * acc_ld + 0] += _mm512_reduce_add_pd(acc30) + s30;
    acc[3 * acc_ld + 1] += _mm512_reduce_add_pd(acc31) + s31;
    acc[3 * acc_ld + 2] += _mm512_reduce_add_pd(acc32) + s32;
    acc[3 * acc_ld + 3] += _mm512_reduce_add_pd(acc33) + s33;
}

void correlate(int ny, int nx, const float *data, float *result) {
    const int row_stride =
        ((nx * (int)sizeof(double) + 63) / 64) * (64 / (int)sizeof(double));

    const size_t bytes = (size_t)ny * row_stride * sizeof(double);
    double *normalized = static_cast<double *>(std::aligned_alloc(64, bytes));

#pragma omp parallel for schedule(static, 1)
    for (int y = 0; y < ny; ++y) {
        __m512d sum = _mm512_setzero_pd();
        __m512d square_sum = _mm512_setzero_pd();

        int x = 0;
        for (; x + 7 < nx; x += 8) {
            __m256 d = _mm256_loadu_ps(data + (size_t)y * nx + x);
            __m512d dd = _mm512_cvtps_pd(d);
            sum = _mm512_add_pd(sum, dd);
            square_sum = _mm512_fmadd_pd(dd, dd, square_sum);
        }

        double final_sum = _mm512_reduce_add_pd(sum);
        double final_square_sum = _mm512_reduce_add_pd(square_sum);

        for (; x < nx; ++x) {
            double d = data[(size_t)y * nx + x];
            final_sum += d;
            final_square_sum += d * d;
        }

        double mean = final_sum / (double)nx;
        double norm =
            std::sqrt(final_square_sum - final_sum * final_sum / (double)nx);

        double scale = 1.0 / norm;
        double bias = -mean * scale;

        __m512d scale_v = _mm512_set1_pd(scale);
        __m512d bias_v = _mm512_set1_pd(bias);

        x = 0;
        for (; x + 7 < nx; x += 8) {
            __m256 d = _mm256_loadu_ps(data + (size_t)y * nx + x);
            __m512d dd = _mm512_cvtps_pd(d);
            __m512d out = _mm512_fmadd_pd(dd, scale_v, bias_v);
            _mm512_store_pd(normalized + (size_t)y * row_stride + x, out);
        }

        for (; x < nx; ++x) {
            double d = data[(size_t)y * nx + x];
            normalized[(size_t)y * row_stride + x] = d * scale + bias;
        }

        for (; x < row_stride; ++x) {
            normalized[(size_t)y * row_stride + x] = 0.0;
        }
    }

    const int i_block_size = 32;
    const int j_block_size = 32;
    const int k_block_size = 256;

#pragma omp parallel
    {
        std::vector<double> acc(i_block_size * j_block_size);
        double *i_cont = std::static_cast<double *>(
            std::aligned_alloc(64, 4 * k_block_size * sizeof(double))
        );
        double *j_cont = std::static_cast<double *>(
            std::aligned_alloc(64, 4 * k_block_size * sizeof(double))
        );
#pragma omp for schedule(dynamic, 1)
        for (int ii = 0; ii < ny; ii += i_block_size) {
            for (int jj = 0; jj <= ii; jj += j_block_size) {
                const int i_end = std::min(ii + i_block_size, ny);
                const int j_end = std::min(jj + j_block_size, ny);

                std::fill(acc.begin(), acc.end(), 0);

                for (int kk = 0; kk < row_stride; kk += k_block_size) {
                    const int k_end = std::min(kk + k_block_size, row_stride);

                    for (int i = ii; i < i_end; i += 4) {
                        const int im = std::min(4, i_end - i);

                        for (int j = jj; j < j_end; j += 4) {
                            const int jm = std::min(4, j_end - j);

                            if (j > i + im - 1) {
                                continue;
                            }

                            double *tile_ptr = acc.data()
                                + (size_t)(i - ii) * j_block_size + (j - jj);

                            if (im == 4 && jm == 4) {
                                for (int k = kk; k < k_end; k += 4 * 8) {
                                    std::memcpy(
                                        i_cont + k + 0,
                                        normalized + (i + 0) * row_stride + k,
                                        8 * sizeof(double)
                                    );
                                }
                                accumulate_4x4_block(
                                    row_stride,
                                    normalized,
                                    i,
                                    j,
                                    kk,
                                    k_end,
                                    tile_ptr,
                                    j_block_size
                                );
                            } else {
                                for (int i2 = 0; i2 < im; i2++) {
                                    for (int j2 = 0; j2 < jm; j2++) {
                                        const int gi = i + i2;
                                        const int gj = j + j2;

                                        if (gj > gi) {
                                            continue;
                                        }

                                        tile_ptr[i2 * j_block_size + j2] +=
                                            row_dot_range(
                                                gi,
                                                gj,
                                                row_stride,
                                                normalized,
                                                kk,
                                                k_end
                                            );
                                    }
                                }
                            }
                        }
                    }
                }

                for (int i = ii; i < i_end; ++i) {
                    for (int j = jj; j < j_end && j <= i; ++j) {
                        result[i + (size_t)j * ny] = (float)
                            acc[(size_t)(i - ii) * j_block_size + (j - jj)];
                    }
                }
            }
        }
    }

    std::free(normalized);
}
