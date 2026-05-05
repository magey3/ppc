#include <immintrin.h>

#include <cmath>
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
        __m512d di = _mm512_loadu_pd(pi + k);
        __m512d dj = _mm512_loadu_pd(pj + k);
        acc = _mm512_fmadd_pd(di, dj, acc);
    }
    double res = 0.0f;
    for (; k < nx; k++) {
        res += normalized[i * nx + k] * normalized[j * nx + k];
    }
    alignas(64) double array_acc[8];
    _mm512_storeu_pd(array_acc, acc);
    for (int l = 0; l < 8; l++) {
        res += array_acc[l];
    }

    return res;
}

void correlate(int ny, int nx, const float *data, float *result) {
    std::vector<double> normalized(ny * nx);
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
        _mm512_storeu_pd(sum_arr, sum);
        _mm512_storeu_pd(square_sum_arr, square_sum);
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
            _mm512_storeu_pd(normalized.data() + y * nx + x, n);
        }
        for (; x < nx; x++) {
            double d = data[y * nx + x];
            normalized[y * nx + x] = d * scale + bias;
        }
    }

    const int block_size = 4;

#pragma omp parallel for schedule(dynamic, 1)
    for (int ii = 0; ii < ny; ii += block_size) {
        for (int jj = 0; jj < ny; jj += block_size) {
            int i_end = std::min(ii + block_size, ny);
            int j_end = std::min(jj + block_size, ny);

            for (int i = ii; i < i_end; i++) {
                for (int j = jj; j <= i && j < j_end; j++) {
                    result[i + j * ny] = row_dot(i, j, nx, ny, normalized);
                }
            }
        }
    }
}
