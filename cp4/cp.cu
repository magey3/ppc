#include <cuda_runtime.h>

#include <cmath>
#include <cstdlib>
#include <iostream>
#include <vector>

static inline int divup(int a, int b) {
    return (a + b - 1) / b;
}

static inline void check(cudaError_t err, const char *context) {
    if (err != cudaSuccess) {
        std::cerr << "CUDA error: " << context << ": "
                  << cudaGetErrorString(err) << std::endl;
        std::exit(EXIT_FAILURE);
    }
}

#define CHECK(x) check(x, #x)

__global__ void
normalize_row(int ny, int nx, const float *input, float *normalized) {
    int y = threadIdx.x + blockIdx.x * blockDim.x;

    if (y >= ny)
        return;

    double square_sum = 0.0f;
    double sum = 0.0f;
    for (int x = 0; x < nx; x++) {
        double d = input[y * nx + x];
        sum += d;
        square_sum += d * d;
    }

    double mean = sum / (double)nx;
    double norm = std::sqrt(square_sum - sum * sum / (double)nx);

    double scale = 1.0 / norm;
    double bias = -mean * scale;

    for (int x = 0; x < nx; x++) {
        double d = input[y * nx + x];
        normalized[y * nx + x] = (float)(d * scale + bias);
    }
}

__global__ void row_dot(int ny, int nx, float *normalized, float *output) {
    int i = threadIdx.x + blockIdx.x * blockDim.x;
    int j = threadIdx.y + blockIdx.y * blockDim.y;

    if (i >= ny || j >= ny)
        return;

    float acc = 0.0f;
    for (int k = 0; k < nx; k++) {
        float ni = normalized[i * nx + k];
        float nj = normalized[j * nx + k];
        acc += ni * nj;
    }
    output[i + j * ny] = acc;
}

/*
This is the function you need to implement. Quick reference:
- input rows: 0 <= y < ny
- input columns: 0 <= x < nx
- element at row y and column x is stored in data[x + y*nx]
- the correlation between rows i and j has to be stored in result[i + j*ny]
- only elements with 0 <= j <= i < ny need to be filled
*/
void correlate(int ny, int nx, const float *data, float *result) {
    float *input = NULL;
    CHECK(cudaMalloc((void **)&input, ny * nx * sizeof(float)));
    float *normalized = NULL;
    CHECK(cudaMalloc((void **)&normalized, ny * nx * sizeof(float)));
    float *output = NULL;
    CHECK(cudaMalloc((void **)&output, ny * ny * sizeof(float)));

    CHECK(
        cudaMemcpy(input, data, ny * nx * sizeof(float), cudaMemcpyHostToDevice)
    );

    dim3 normalizeBlock(256);
    dim3 normalizeGrid(divup(ny, normalizeBlock.x));
    normalize_row<<<normalizeGrid, normalizeBlock>>>(ny, nx, input, normalized);
    CHECK(cudaGetLastError());

    dim3 dotBlock(16, 16);
    dim3 dotGrid(divup(ny, dotBlock.x), divup(ny, dotBlock.y));
    row_dot<<<dotGrid, dotBlock>>>(ny, nx, normalized, output);
    CHECK(cudaGetLastError());

    CHECK(cudaMemcpy(
        result,
        output,
        ny * ny * sizeof(float),
        cudaMemcpyDeviceToHost
    ));

    CHECK(cudaFree(input));
    CHECK(cudaFree(normalized));
    CHECK(cudaFree(output));
}
