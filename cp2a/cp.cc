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
        const float *row = data + y * nx;

        int x = 0;
        double sum = 0.0f;
        for (; x < nx; x++) {
            sum += row[x];
        }

        double avg = sum / nx;

        double *norm_row = normalized.data() + y * nx;

        double square_sum = 0.0f;
        for (x = 0; x < nx; x++) {
            double d = row[x] - avg;
            square_sum += d * d;
            norm_row[x] = d;
        }

        double inverse_norm = 1.0 / std::sqrt(square_sum);

        for (x = 0; x < nx; x++) {
            norm_row[x] *= inverse_norm;
        }
    }

    for (int i = 0; i < ny; i++) {
        for (int j = 0; j <= i; j++) {
            double acc0 = 0.0f;
            double acc1 = 0.0f;
            double acc2 = 0.0f;
            double acc3 = 0.0f;
            double acc4 = 0.0f;
            double acc5 = 0.0f;
            double acc6 = 0.0f;
            double acc7 = 0.0f;

            int k = 0;
            for (; k + 7 < nx; k += 8) {
                double di0 = normalized[i * nx + k];
                double di1 = normalized[i * nx + k + 1];
                double di2 = normalized[i * nx + k + 2];
                double di3 = normalized[i * nx + k + 3];
                double di4 = normalized[i * nx + k + 4];
                double di5 = normalized[i * nx + k + 5];
                double di6 = normalized[i * nx + k + 6];
                double di7 = normalized[i * nx + k + 7];

                double dj0 = normalized[j * nx + k];
                double dj1 = normalized[j * nx + k + 1];
                double dj2 = normalized[j * nx + k + 2];
                double dj3 = normalized[j * nx + k + 3];
                double dj4 = normalized[j * nx + k + 4];
                double dj5 = normalized[j * nx + k + 5];
                double dj6 = normalized[j * nx + k + 6];
                double dj7 = normalized[j * nx + k + 7];

                acc0 += di0 * dj0;
                acc1 += di1 * dj1;
                acc2 += di2 * dj2;
                acc3 += di3 * dj3;
                acc4 += di4 * dj4;
                acc5 += di5 * dj5;
                acc6 += di6 * dj6;
                acc7 += di7 * dj7;
            }

            double acc = acc0 + acc1 + acc2 + acc3 + acc4 + acc5 + acc6 + acc7;

            for (; k < nx; k++) {
                acc += normalized[i * nx + k] * normalized[j * nx + k];
            }

            result[i + j * ny] = acc;
        }
    }
}
