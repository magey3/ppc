#include <cstddef>
#include <cstring>
#include <limits>
#include <vector>

struct Result {
    int y0;
    int x0;
    int y1;
    int x1;
    float outer[3];
    float inner[3];
};

static inline int index(int c, int x, int y, int nx) {
    return c + 3 * x + 3 * nx * y;
}

void prefix_sums(
    int ny,
    int nx,
    const float *data,
    std::vector<double> &sum,
    std::vector<double> &square_sum
) {
    for (int c = 0; c < 3; ++c) {
        for (int y = 0; y < ny; ++y) {
            double row_sum = 0.0;
            double row_sq_sum = 0.0;
            for (int x = 0; x < nx; ++x) {
                const double v = data[index(c, x, y, nx)];
                row_sum += v;
                row_sq_sum += v * v;

                const int i = index(c, x, y, nx);
                if (y == 0) {
                    sum[i] = row_sum;
                    square_sum[i] = row_sq_sum;
                } else {
                    sum[i] = sum[index(c, x, y - 1, nx)] + row_sum;
                    square_sum[i] =
                        square_sum[index(c, x, y - 1, nx)] + row_sq_sum;
                }
            }
        }
    }
}

inline double get_rect(
    const std::vector<double> &arr,
    int nx,
    int c,
    int x0,
    int y0,
    int x1,
    int y1
) {
    const int xi = x1 - 1;
    const int yi = y1 - 1;

    const double bottom_right = arr[index(c, xi, yi, nx)];
    const double bottom_left = (x0 > 0) ? arr[index(c, x0 - 1, yi, nx)] : 0.0;
    const double top_right = (y0 > 0) ? arr[index(c, xi, y0 - 1, nx)] : 0.0;
    const double top_left =
        (x0 > 0 && y0 > 0) ? arr[index(c, x0 - 1, y0 - 1, nx)] : 0.0;

    return bottom_right - bottom_left - top_right + top_left;
}

/*
This is the function you need to implement. Quick reference:
- x coordinates: 0 <= x < nx
- y coordinates: 0 <= y < ny
- color components: 0 <= c < 3
- input: data[c + 3 * x + 3 * nx * y]
*/
Result segment(int ny, int nx, const float *data) {
    Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
    double best_error = std::numeric_limits<double>::infinity();

    std::vector<double> sum(3 * nx * ny);
    std::vector<double> square_sum(3 * nx * ny);

    prefix_sums(ny, nx, data, sum, square_sum);

    double sum_total[3];
    double square_sum_total[3];
    for (int c = 0; c < 3; ++c) {
        const int last = index(c, nx - 1, ny - 1, nx);
        sum_total[c] = sum[last];
        square_sum_total[c] = square_sum[last];
    }

    const int n_pixels = nx * ny;

    for (int hy = 1; hy <= ny; ++hy) {
        for (int hx = 1; hx <= nx; ++hx) {
            for (int y0 = 0; y0 + hy <= ny; ++y0) {
                const int y1 = y0 + hy;
                for (int x0 = 0; x0 + hx <= nx; ++x0) {
                    const int x1 = x0 + hx;

                    double err = 0.0;
                    float outer[3];
                    float inner[3];

                    const int n_inner = hx * hy;
                    const int n_outer = n_pixels - n_inner;

                    for (int c = 0; c < 3; ++c) {
                        const double sum_inner =
                            get_rect(sum, nx, c, x0, y0, x1, y1);
                        const double square_sum_inner =
                            get_rect(square_sum, nx, c, x0, y0, x1, y1);

                        const double sum_outer = sum_total[c] - sum_inner;
                        const double square_sum_outer =
                            square_sum_total[c] - square_sum_inner;

                        const double mean_inner =
                            sum_inner / static_cast<double>(n_inner);
                        const double mean_outer =
                            sum_outer / static_cast<double>(n_outer);

                        inner[c] = static_cast<float>(mean_inner);
                        outer[c] = static_cast<float>(mean_outer);

                        const double square_sum_error_inner = square_sum_inner
                            - (sum_inner * sum_inner)
                                / static_cast<double>(n_inner);
                        const double square_sum_error_outer = square_sum_outer
                            - (sum_outer * sum_outer)
                                / static_cast<double>(n_outer);

                        err += square_sum_error_inner + square_sum_error_outer;
                    }

                    if (err < best_error) {
                        best_error = err;
                        result.x0 = x0;
                        result.x1 = x1;
                        result.y0 = y0;
                        result.y1 = y1;
                        std::memcpy(result.inner, inner, sizeof(inner));
                        std::memcpy(result.outer, outer, sizeof(outer));
                    }
                }
            }
        }
    }

    return result;
}
