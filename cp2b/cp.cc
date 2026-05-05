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
#pragma omp parallel for
    for (int y = 0; y < ny; y++) {
        double sum = 0.0f;
        for (int x = 0; x < nx; x++) {
            sum += data[x + y * nx];
        }
        double avg = sum / nx;
        for (int x = 0; x < nx; x++) {
            normalized[x + y * nx] = data[x + y * nx] - avg;
        }
        double square_sum = 0.0f;
        for (int x = 0; x < nx; x++) {
            double d = normalized[x + y * nx];
            square_sum += d * d;
        }
        double inverse_norm = 1.0f / std::sqrt(square_sum);
        for (int x = 0; x < nx; x++) {
            normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        }
    }

#pragma omp parallel for collapse(2)
    for (int i = 0; i < ny; i++) {
        for (int j = 0; j <= i; j++) {
            double acc = 0.0f;
            for (int k = 0; k < nx; k++) {
                acc += normalized[i * nx + k] * normalized[j * nx + k];
            }
            result[i + j * ny] = acc;
        }
    }
}
