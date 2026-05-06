#include <immintrin.h>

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

double row_dot(int i, int j, int nx, int ny, std::vector<double> &normalized) {
    __m512d acc = _mm512_setzero_pd();

    const double *pi = normalized.data() + i * nx;
    const double *pj = normalized.data() + j * nx;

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
#pragma omp parallel for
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
        int i_end = std::min(ii + block_size, ny);
        for (int jj = 0; jj <= ii; jj += block_size) {
            int j_end = std::min(jj + block_size, ny);

            const int ti = i_end - ii;
            const int tj = j_end - jj;

            const bool row0 = ti >= 1;
            const bool row1 = ti >= 2;
            const bool row2 = ti >= 3;
            const bool row3 = ti >= 4;

            const bool col0 = tj >= 1;
            const bool col1 = tj >= 2;
            const bool col2 = tj >= 3;
            const bool col3 = tj >= 4;

            auto need = [&](int li, int lj) -> bool {
                return (li < ti) && (lj < tj) && ((jj + lj) <= (ii + li));
            };

            const bool n00 = need(0, 0);
            const bool n01 = need(0, 1);
            const bool n02 = need(0, 2);
            const bool n03 = need(0, 3);
            const bool n10 = need(1, 0);
            const bool n11 = need(1, 1);
            const bool n12 = need(1, 2);
            const bool n13 = need(1, 3);
            const bool n20 = need(2, 0);
            const bool n21 = need(2, 1);
            const bool n22 = need(2, 2);
            const bool n23 = need(2, 3);
            const bool n30 = need(3, 0);
            const bool n31 = need(3, 1);
            const bool n32 = need(3, 2);
            const bool n33 = need(3, 3);

            __m512d acc00, acc01, acc02, acc03;
            __m512d acc10, acc11, acc12, acc13;
            __m512d acc20, acc21, acc22, acc23;
            __m512d acc30, acc31, acc32, acc33;

            if (n00)
                acc00 = _mm512_setzero_pd();
            if (n01)
                acc01 = _mm512_setzero_pd();
            if (n02)
                acc02 = _mm512_setzero_pd();
            if (n03)
                acc03 = _mm512_setzero_pd();

            if (n10)
                acc10 = _mm512_setzero_pd();
            if (n11)
                acc11 = _mm512_setzero_pd();
            if (n12)
                acc12 = _mm512_setzero_pd();
            if (n13)
                acc13 = _mm512_setzero_pd();

            if (n20)
                acc20 = _mm512_setzero_pd();
            if (n21)
                acc21 = _mm512_setzero_pd();
            if (n22)
                acc22 = _mm512_setzero_pd();
            if (n23)
                acc23 = _mm512_setzero_pd();

            if (n30)
                acc30 = _mm512_setzero_pd();
            if (n31)
                acc31 = _mm512_setzero_pd();
            if (n32)
                acc32 = _mm512_setzero_pd();
            if (n33)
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

                if (row0) {
                    di0 = _mm512_load_pd(
                        normalized + (size_t)(ii + 0) * row_stride + k
                    );
                }
                if (row1) {
                    di1 = _mm512_load_pd(
                        normalized + (size_t)(ii + 1) * row_stride + k
                    );
                }
                if (row2) {
                    di2 = _mm512_load_pd(
                        normalized + (size_t)(ii + 2) * row_stride + k
                    );
                }
                if (row3) {
                    di3 = _mm512_load_pd(
                        normalized + (size_t)(ii + 3) * row_stride + k
                    );
                }

                if (col0) {
                    dj0 = _mm512_load_pd(
                        normalized + (size_t)(jj + 0) * row_stride + k
                    );
                }
                if (col1) {
                    dj1 = _mm512_load_pd(
                        normalized + (size_t)(jj + 1) * row_stride + k
                    );
                }
                if (col2) {
                    dj2 = _mm512_load_pd(
                        normalized + (size_t)(jj + 2) * row_stride + k
                    );
                }
                if (col3) {
                    dj3 = _mm512_load_pd(
                        normalized + (size_t)(jj + 3) * row_stride + k
                    );
                }

                if (n00)
                    acc00 = _mm512_fmadd_pd(di0, dj0, acc00);
                if (n01)
                    acc01 = _mm512_fmadd_pd(di0, dj1, acc01);
                if (n02)
                    acc02 = _mm512_fmadd_pd(di0, dj2, acc02);
                if (n03)
                    acc03 = _mm512_fmadd_pd(di0, dj3, acc03);

                if (n10)
                    acc10 = _mm512_fmadd_pd(di1, dj0, acc10);
                if (n11)
                    acc11 = _mm512_fmadd_pd(di1, dj1, acc11);
                if (n12)
                    acc12 = _mm512_fmadd_pd(di1, dj2, acc12);
                if (n13)
                    acc13 = _mm512_fmadd_pd(di1, dj3, acc13);

                if (n20)
                    acc20 = _mm512_fmadd_pd(di2, dj0, acc20);
                if (n21)
                    acc21 = _mm512_fmadd_pd(di2, dj1, acc21);
                if (n22)
                    acc22 = _mm512_fmadd_pd(di2, dj2, acc22);
                if (n23)
                    acc23 = _mm512_fmadd_pd(di2, dj3, acc23);

                if (n30)
                    acc30 = _mm512_fmadd_pd(di3, dj0, acc30);
                if (n31)
                    acc31 = _mm512_fmadd_pd(di3, dj1, acc31);
                if (n32)
                    acc32 = _mm512_fmadd_pd(di3, dj2, acc32);
                if (n33)
                    acc33 = _mm512_fmadd_pd(di3, dj3, acc33);
            }

            double s00 = 0.0, s01 = 0.0, s02 = 0.0, s03 = 0.0;
            double s10 = 0.0, s11 = 0.0, s12 = 0.0, s13 = 0.0;
            double s20 = 0.0, s21 = 0.0, s22 = 0.0, s23 = 0.0;
            double s30 = 0.0, s31 = 0.0, s32 = 0.0, s33 = 0.0;

            for (; k < nx; ++k) {
                if (row0) {
                    double vi0 = normalized[(size_t)(ii + 0) * row_stride + k];
                    if (n00)
                        s00 +=
                            vi0 * normalized[(size_t)(jj + 0) * row_stride + k];
                    if (n01)
                        s01 +=
                            vi0 * normalized[(size_t)(jj + 1) * row_stride + k];
                    if (n02)
                        s02 +=
                            vi0 * normalized[(size_t)(jj + 2) * row_stride + k];
                    if (n03)
                        s03 +=
                            vi0 * normalized[(size_t)(jj + 3) * row_stride + k];
                }
                if (row1) {
                    double vi1 = normalized[(size_t)(ii + 1) * row_stride + k];
                    if (n10)
                        s10 +=
                            vi1 * normalized[(size_t)(jj + 0) * row_stride + k];
                    if (n11)
                        s11 +=
                            vi1 * normalized[(size_t)(jj + 1) * row_stride + k];
                    if (n12)
                        s12 +=
                            vi1 * normalized[(size_t)(jj + 2) * row_stride + k];
                    if (n13)
                        s13 +=
                            vi1 * normalized[(size_t)(jj + 3) * row_stride + k];
                }
                if (row2) {
                    double vi2 = normalized[(size_t)(ii + 2) * row_stride + k];
                    if (n20)
                        s20 +=
                            vi2 * normalized[(size_t)(jj + 0) * row_stride + k];
                    if (n21)
                        s21 +=
                            vi2 * normalized[(size_t)(jj + 1) * row_stride + k];
                    if (n22)
                        s22 +=
                            vi2 * normalized[(size_t)(jj + 2) * row_stride + k];
                    if (n23)
                        s23 +=
                            vi2 * normalized[(size_t)(jj + 3) * row_stride + k];
                }
                if (row3) {
                    double vi3 = normalized[(size_t)(ii + 3) * row_stride + k];
                    if (n30)
                        s30 +=
                            vi3 * normalized[(size_t)(jj + 0) * row_stride + k];
                    if (n31)
                        s31 +=
                            vi3 * normalized[(size_t)(jj + 1) * row_stride + k];
                    if (n32)
                        s32 +=
                            vi3 * normalized[(size_t)(jj + 2) * row_stride + k];
                    if (n33)
                        s33 +=
                            vi3 * normalized[(size_t)(jj + 3) * row_stride + k];
                }
            }

            alignas(64) double lanes[8];
            auto reduce8 = [&](const __m512d &v) -> double {
                _mm512_store_pd(lanes, v);
                double s = 0.0;
                for (int l = 0; l < 8; ++l)
                    s += lanes[l];
                return s;
            };

            if (n00)
                result[(ii + 0) + (size_t)(jj + 0) * ny] =
                    (float)((n00 ? reduce8(acc00) : 0.0) + s00);
            if (n01)
                result[(ii + 0) + (size_t)(jj + 1) * ny] =
                    (float)((n01 ? reduce8(acc01) : 0.0) + s01);
            if (n02)
                result[(ii + 0) + (size_t)(jj + 2) * ny] =
                    (float)((n02 ? reduce8(acc02) : 0.0) + s02);
            if (n03)
                result[(ii + 0) + (size_t)(jj + 3) * ny] =
                    (float)((n03 ? reduce8(acc03) : 0.0) + s03);

            if (n10)
                result[(ii + 1) + (size_t)(jj + 0) * ny] =
                    (float)((n10 ? reduce8(acc10) : 0.0) + s10);
            if (n11)
                result[(ii + 1) + (size_t)(jj + 1) * ny] =
                    (float)((n11 ? reduce8(acc11) : 0.0) + s11);
            if (n12)
                result[(ii + 1) + (size_t)(jj + 2) * ny] =
                    (float)((n12 ? reduce8(acc12) : 0.0) + s12);
            if (n13)
                result[(ii + 1) + (size_t)(jj + 3) * ny] =
                    (float)((n13 ? reduce8(acc13) : 0.0) + s13);

            if (n20)
                result[(ii + 2) + (size_t)(jj + 0) * ny] =
                    (float)((n20 ? reduce8(acc20) : 0.0) + s20);
            if (n21)
                result[(ii + 2) + (size_t)(jj + 1) * ny] =
                    (float)((n21 ? reduce8(acc21) : 0.0) + s21);
            if (n22)
                result[(ii + 2) + (size_t)(jj + 2) * ny] =
                    (float)((n22 ? reduce8(acc22) : 0.0) + s22);
            if (n23)
                result[(ii + 2) + (size_t)(jj + 3) * ny] =
                    (float)((n23 ? reduce8(acc23) : 0.0) + s23);

            if (n30)
                result[(ii + 3) + (size_t)(jj + 0) * ny] =
                    (float)((n30 ? reduce8(acc30) : 0.0) + s30);
            if (n31)
                result[(ii + 3) + (size_t)(jj + 1) * ny] =
                    (float)((n31 ? reduce8(acc31) : 0.0) + s31);
            if (n32)
                result[(ii + 3) + (size_t)(jj + 2) * ny] =
                    (float)((n32 ? reduce8(acc32) : 0.0) + s32);
            if (n33)
                result[(ii + 3) + (size_t)(jj + 3) * ny] =
                    (float)((n33 ? reduce8(acc33) : 0.0) + s33);
        }
    }
    std::free(normalized);
}
