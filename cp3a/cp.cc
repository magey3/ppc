#include <immintrin.h>
#include <omp.h>

#include <cmath>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <vector>

/*
This is the function you need to implement. Quick reference:
- input rows: 0 <= y < ny
- input columns: 0 <= x < nx
- element at row y and column x is stored in data[x + y*nx]
- correlation between rows i and row j has to be stored in result[i + j*ny]
- only parts with 0 <= j <= i < ny need to be filled
*/

double row_dot(int i, int j, int nx, int ny, const double *normalized) {
    __m512d acc = _mm512_setzero_pd();

    const double *pi = normalized + i * nx;
    const double *pj = normalized + j * nx;

    const int prefetch_distance = 128;

    int k = 0;
    for (; k + 7 < nx; k += 8) {
        __m512d di = _mm512_load_pd(pi + k);
        __m512d dj = _mm512_load_pd(pj + k);
        acc = _mm512_fmadd_pd(di, dj, acc);
    }
    double res = 0.0f;
    for (; k < nx; k++) {
        res += normalized[i * nx + k] * normalized[j * nx + k];
    }
    alignas(64) double array_acc[8];
    _mm512_store_pd(array_acc, acc);
    for (int l = 0; l < 8; l++) {
        res += array_acc[l];
    }

    return res;
}

void correlate(int ny, int nx, const float *data, float *result) {
    int row_stride = ((nx * sizeof(double) + 63) / 64) * (64 / sizeof(double));
    size_t bytes = (size_t)ny * row_stride * sizeof(double);
    double *normalized = static_cast<double *>(std::aligned_alloc(64, bytes));
#pragma omp parallel for schedule(static, 1)
    for (int y = 0; y < ny; y++) {
        __m512d sum = _mm512_setzero_pd();
        __m512d square_sum = _mm512_setzero_pd();
        int x = 0;
        for (; x + 7 < nx; x += 8) {
            __m256 d = _mm256_loadu_ps(data + y * nx + x);
            __m512d dd = _mm512_cvtps_pd(d);
            __m512d square = _mm512_mul_pd(dd, dd);
            sum = _mm512_add_pd(sum, dd);
            square_sum = _mm512_add_pd(square_sum, square);
        }
        double final_sum = 0.0f;
        double final_square_sum = 0.0f;
        for (; x < nx; x++) {
            double d = data[y * nx + x];
            final_sum += d;
            final_square_sum += d * d;
        }
        alignas(64) double sum_arr[8];
        alignas(64) double square_sum_arr[8];
        _mm512_store_pd(sum_arr, sum);
        _mm512_store_pd(square_sum_arr, square_sum);
        for (int k = 0; k < 8; k++) {
            final_sum += sum_arr[k];
            final_square_sum += square_sum_arr[k];
        }

        double mean = final_sum / (double)nx;
        double norm =
            std::sqrt(final_square_sum - final_sum * final_sum / (double)nx);

        double scale = 1.0f / norm;
        double bias = -mean * scale;

        __m512d bias_v = _mm512_set1_pd(bias);
        __m512d scale_v = _mm512_set1_pd(scale);

        for (x = 0; x + 7 < nx; x += 8) {
            __m256 d = _mm256_loadu_ps(data + y * nx + x);
            __m512d dd = _mm512_cvtps_pd(d);
            __m512d n = _mm512_fmadd_pd(dd, scale_v, bias_v);
            _mm512_store_pd(normalized + y * row_stride + x, n);
        }
        for (; x < nx; x++) {
            double d = data[y * nx + x];
            normalized[y * row_stride + x] = d * scale + bias;
        }

        for (; x < row_stride; x++) {
            normalized[y * row_stride + x] = 0;
        }
    }

    const int block_size = 4;

#pragma omp parallel for schedule(dynamic, 1)
    for (int ii = 0; ii < ny; ii += block_size) {
        for (int jj = 0; jj <= ii; jj += block_size) {
            int i_end = std::min(ii + block_size, ny);
            int j_end = std::min(jj + block_size, ny);

            const int ti = i_end - ii;
            const int tj = j_end - jj;

            if (ti == 4 && tj == 4) {
                __m512d acc00, acc01, acc02, acc03;
                __m512d acc10, acc11, acc12, acc13;
                __m512d acc20, acc21, acc22, acc23;
                __m512d acc30, acc31, acc32, acc33;

                acc00 = _mm512_setzero_pd();
                acc01 = _mm512_setzero_pd();
                acc02 = _mm512_setzero_pd();
                acc03 = _mm512_setzero_pd();

                acc10 = _mm512_setzero_pd();
                acc11 = _mm512_setzero_pd();
                acc12 = _mm512_setzero_pd();
                acc13 = _mm512_setzero_pd();

                acc20 = _mm512_setzero_pd();
                acc21 = _mm512_setzero_pd();
                acc22 = _mm512_setzero_pd();
                acc23 = _mm512_setzero_pd();

                acc30 = _mm512_setzero_pd();
                acc31 = _mm512_setzero_pd();
                acc32 = _mm512_setzero_pd();
                acc33 = _mm512_setzero_pd();

                int k = 0;
                for (; k + 7 < nx; k += 8) {
                    __m512d di0 = _mm512_setzero_pd();
                    __m512d di1 = _mm512_setzero_pd();
                    __m512d di2 = _mm512_setzero_pd();
                    __m512d di3 = _mm512_setzero_pd();

                    __m512d dj0 = _mm512_setzero_pd();
                    __m512d dj1 = _mm512_setzero_pd();
                    __m512d dj2 = _mm512_setzero_pd();
                    __m512d dj3 = _mm512_setzero_pd();

                    di0 = _mm512_load_pd(
                        normalized + (size_t)(ii + 0) * row_stride + k
                    );
                    di1 = _mm512_load_pd(
                        normalized + (size_t)(ii + 1) * row_stride + k
                    );
                    di2 = _mm512_load_pd(
                        normalized + (size_t)(ii + 2) * row_stride + k
                    );
                    di3 = _mm512_load_pd(
                        normalized + (size_t)(ii + 3) * row_stride + k
                    );

                    dj0 = _mm512_load_pd(
                        normalized + (size_t)(jj + 0) * row_stride + k
                    );
                    dj1 = _mm512_load_pd(
                        normalized + (size_t)(jj + 1) * row_stride + k
                    );
                    dj2 = _mm512_load_pd(
                        normalized + (size_t)(jj + 2) * row_stride + k
                    );
                    dj3 = _mm512_load_pd(
                        normalized + (size_t)(jj + 3) * row_stride + k
                    );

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

                for (; k < nx; ++k) {
                    double vi0 = normalized[(size_t)(ii + 0) * row_stride + k];
                    s00 += vi0 * normalized[(size_t)(jj + 0) * row_stride + k];
                    s01 += vi0 * normalized[(size_t)(jj + 1) * row_stride + k];
                    s02 += vi0 * normalized[(size_t)(jj + 2) * row_stride + k];
                    s03 += vi0 * normalized[(size_t)(jj + 3) * row_stride + k];

                    double vi1 = normalized[(size_t)(ii + 1) * row_stride + k];
                    s10 += vi1 * normalized[(size_t)(jj + 0) * row_stride + k];
                    s11 += vi1 * normalized[(size_t)(jj + 1) * row_stride + k];
                    s12 += vi1 * normalized[(size_t)(jj + 2) * row_stride + k];
                    s13 += vi1 * normalized[(size_t)(jj + 3) * row_stride + k];

                    double vi2 = normalized[(size_t)(ii + 2) * row_stride + k];
                    s20 += vi2 * normalized[(size_t)(jj + 0) * row_stride + k];
                    s21 += vi2 * normalized[(size_t)(jj + 1) * row_stride + k];
                    s22 += vi2 * normalized[(size_t)(jj + 2) * row_stride + k];
                    s23 += vi2 * normalized[(size_t)(jj + 3) * row_stride + k];

                    double vi3 = normalized[(size_t)(ii + 3) * row_stride + k];
                    s30 += vi3 * normalized[(size_t)(jj + 0) * row_stride + k];
                    s31 += vi3 * normalized[(size_t)(jj + 1) * row_stride + k];
                    s32 += vi3 * normalized[(size_t)(jj + 2) * row_stride + k];
                    s33 += vi3 * normalized[(size_t)(jj + 3) * row_stride + k];
                }

                alignas(64) double lanes[8];
                auto reduce8 = [&](const __m512d &v) -> double {
                    _mm512_store_pd(lanes, v);
                    double s = 0.0;
                    for (int l = 0; l < 8; ++l)
                        s += lanes[l];
                    return s;
                };

                const int i0 = ii + 0, i1 = ii + 1, i2 = ii + 2, i3 = ii + 3;
                const int j0 = jj + 0, j1 = jj + 1, j2 = jj + 2, j3 = jj + 3;

                if (j0 <= i0)
                    result[i0 + (size_t)j0 * ny] =
                        (float)(reduce8(acc00) + s00);
                if (j1 <= i0)
                    result[i0 + (size_t)j1 * ny] =
                        (float)(reduce8(acc01) + s01);
                if (j2 <= i0)
                    result[i0 + (size_t)j2 * ny] =
                        (float)(reduce8(acc02) + s02);
                if (j3 <= i0)
                    result[i0 + (size_t)j3 * ny] =
                        (float)(reduce8(acc03) + s03);

                if (j0 <= i1)
                    result[i1 + (size_t)j0 * ny] =
                        (float)(reduce8(acc10) + s10);
                if (j1 <= i1)
                    result[i1 + (size_t)j1 * ny] =
                        (float)(reduce8(acc11) + s11);
                if (j2 <= i1)
                    result[i1 + (size_t)j2 * ny] =
                        (float)(reduce8(acc12) + s12);
                if (j3 <= i1)
                    result[i1 + (size_t)j3 * ny] =
                        (float)(reduce8(acc13) + s13);

                if (j0 <= i2)
                    result[i2 + (size_t)j0 * ny] =
                        (float)(reduce8(acc20) + s20);
                if (j1 <= i2)
                    result[i2 + (size_t)j1 * ny] =
                        (float)(reduce8(acc21) + s21);
                if (j2 <= i2)
                    result[i2 + (size_t)j2 * ny] =
                        (float)(reduce8(acc22) + s22);
                if (j3 <= i2)
                    result[i2 + (size_t)j3 * ny] =
                        (float)(reduce8(acc23) + s23);

                if (j0 <= i3)
                    result[i3 + (size_t)j0 * ny] =
                        (float)(reduce8(acc30) + s30);
                if (j1 <= i3)
                    result[i3 + (size_t)j1 * ny] =
                        (float)(reduce8(acc31) + s31);
                if (j2 <= i3)
                    result[i3 + (size_t)j2 * ny] =
                        (float)(reduce8(acc32) + s32);
                if (j3 <= i3)
                    result[i3 + (size_t)j3 * ny] =
                        (float)(reduce8(acc33) + s33);
            } else {
                for (int i = ii; i < i_end; i++) {
                    for (int j = jj; j <= i && j < j_end; j++) {
                        result[i + j * ny] =
                            row_dot(i, j, row_stride, ny, normalized);
                    }
                }
            }
        }
    }
    std::free(normalized);
}
