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
void correlate(int ny, int nx, const float *data, float *result) {
    std::vector<double> normalized(ny * nx);
    for (int y = 0; y < ny; y++) {
        __m512d acc = _mm512_setzero_pd();
        int x = 0;
        for (; x + 7 < nx; x += 8) {
            __m256 d = _mm256_loadu_ps(data + x + y * nx);
            __m512d dd = _mm512_cvtps_pd(d);
            acc = _mm512_add_pd(acc, dd);
        }
        double sum = 0.0f;
        for (; x < nx; x++) {
            sum += data[x + y * nx];
        }

        alignas(64) double array_acc[8];
        _mm512_storeu_pd(array_acc, acc);
        for (int l = 0; l < 8; l++) {
            sum += array_acc[l];
        }

        double avg = sum / nx;
        for (x = 0; x + 7 < nx; x += 8) {
            __m256 d = _mm256_loadu_ps(data + x + y * nx);
            __m512d dd = _mm512_cvtps_pd(d);
            __m512d avgv = _mm512_set1_pd(avg);
            __m512d res = _mm512_sub_pd(dd, avgv);
            _mm512_storeu_pd(normalized.data() + x + y * nx, res);
        }
        for (; x < nx; x++) {
            normalized[x + y * nx] = data[x + y * nx] - avg;
        }

        acc = _mm512_setzero_pd();
        for (x = 0; x + 7 < nx; x += 8) {
            __m512d d = _mm512_loadu_pd(normalized.data() + x + y * nx);
            __m512d square = _mm512_mul_pd(d, d);
            acc = _mm512_add_pd(acc, square);
        }

        double square_sum = 0.0f;
        _mm512_storeu_pd(array_acc, acc);
        for (int l = 0; l < 8; l++) {
            square_sum += array_acc[l];
        }

        for (; x < nx; x++) {
            double d = normalized[x + y * nx];
            square_sum += d * d;
        }

        double inverse_norm = 1.0f / std::sqrt(square_sum);
        for (x = 0; x + 7 < nx; x += 8) {
            __m512d d = _mm512_loadu_pd(normalized.data() + x + y * nx);
            __m512d inv_normv = _mm512_set1_pd(inverse_norm);
            __m512d res = _mm512_mul_pd(d, inv_normv);
            _mm512_storeu_pd(normalized.data() + x + y * nx, res);
        }
        for (; x < nx; x++) {
            normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        }
    }

    for (int i = 0; i < ny; i++) {
        for (int j = 0; j <= i; j++) {
            __m512d acc = _mm512_setzero_pd();
            int k = 0;
            for (; k + 7 < nx; k += 8) {
                __m512d di = _mm512_loadu_pd(normalized.data() + i * nx + k);
                __m512d dj = _mm512_loadu_pd(normalized.data() + j * nx + k);
                __m512d multiplied = _mm512_mul_pd(di, dj);
                acc = _mm512_add_pd(acc, multiplied);
            }
            alignas(64) double array_acc[8];
            _mm512_storeu_pd(array_acc, acc);
            double res = 0.0f;
            for (int l = 0; l < 8; l++) {
                res += array_acc[l];
            }
            for (; k < nx; k++) {
                res += normalized[i * nx + k] * normalized[j * nx + k];
            }
            result[i + j * ny] = res;
        }
    }
}
