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
    std::vector<double> averages(ny);
    std::vector<double> inverse_norms(ny);
    for (int y = 0; y < ny; y++) {
        double sum = 0.0f;
        for (int x = 0; x < nx; x++) {
            sum += data[x + y * nx];
        }
        double avg = sum / nx;
        double square_sum = 0.0f;
        for (int x = 0; x < nx; x++) {
            double d = data[x + y * nx] - avg;
            square_sum += d * d;
        }
        double inverse_norm = 1.0f / std::sqrt(square_sum);
        averages[y] = avg;
        inverse_norms[y] = inverse_norm;
    }

    for (int i = 0; i < ny; i++) {
        for (int j = 0; j <= i; j++) {
            double acc = 0.0f;
            double avgi = averages[i];
            double avgj = averages[j];
            double inv_normi = inverse_norms[i];
            double inv_normj = inverse_norms[j];
            for (int k = 0; k < nx; k++) {
                double ni = (data[i * nx + k] - avgi) * inv_normi;
                double nj = (data[j * nx + k] - avgj) * inv_normj;
                acc += ni * nj;
            }
            result[i + j * ny] = acc;
        }
    }
}
