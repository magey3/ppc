#include <cmath>
#include <vector>

/*
This is the function you need to implement. Quick reference:
- input rows: 0 <= y < ny
- input columns: 0 <= x < nx
- element at row y and column x is stored in data[x + y*nx]
- the correlation between rows i and j has to be stored in result[i + j*ny]
- only elements with 0 <= j <= i < ny need to be filled
*/
void correlate(int ny, int nx, const float *data, float *result) {
    std::vector<double> normalized(ny * nx);

    for (int y = 0; y < ny; y++) {
        double square_sum = 0.0f;
        double sum = 0.0f;
        for (int x = 0; x < nx; x++) {
            double d = data[y * nx + x];
            sum += d;
            square_sum += d * d;
        }

        double mean = sum / (double)nx;
        double norm = std::sqrt(square_sum - sum * sum / (double)nx);

        double scale = 1.0 / norm;
        double bias = -mean * scale;

        for (int x = 0; x < nx; x++) {
            double d = data[y * nx + x];
            normalized[y * nx + x] = d * scale + bias;
        }
    }

    for (int i = 0; i < ny; i++) {
        for (int j = 0; j <= i; j++) {
            double acc = 0.0f;
            for (int k = 0; k < nx; k++) {
                double ni = normalized[i * nx + k];
                double nj = normalized[j * nx + k];
                acc += ni * nj;
            }
            result[i + j * ny] = acc;
        }
    }
}
