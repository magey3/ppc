#include <stdlib.h>

#include <algorithm>
#include <vector>

/*
This is the function you need to implement. Quick reference:
- input rows: 0 <= y < ny
- input columns: 0 <= x < nx
- element at row y and column x is stored in in[x + y*nx]
- for each pixel (x, y), store the median of the pixels (a, b) which satisfy
  max(x-hx, 0) <= a < min(x+hx+1, nx), max(y-hy, 0) <= b < min(y+hy+1, ny)
  in out[x + y*nx].
*/
void mf(int ny, int nx, int hy, int hx, const float *in, float *out) {
#pragma omp parallel
    {
        std::vector<float> buf((2 * hx + 1) * (2 * hy + 1));
#pragma omp for
        for (int y = 0; y < ny; y++) {
            for (int x = 0; x < nx; x++) {
                int n = 0;
                for (int i = std::max(y - hy, 0); i <= std::min(y + hy, ny - 1);
                     i++) {
                    for (int j = std::max(x - hx, 0);
                         j <= std::min(x + hx, nx - 1);
                         j++) {
                        buf[n++] = in[i * nx + j];
                    }
                }
                if (n % 2 == 0) {
                    int k = n / 2;
                    std::nth_element(
                        buf.begin(),
                        buf.begin() + k,
                        buf.begin() + n
                    );
                    float a = buf[k];
                    std::nth_element(
                        buf.begin(),
                        buf.begin() + k - 1,
                        buf.begin() + k
                    );
                    float b = buf[k - 1];
                    out[y * nx + x] = (a + b) * 0.5f;
                } else {
                    int k = n / 2;
                    std::nth_element(
                        buf.begin(),
                        buf.begin() + k,
                        buf.begin() + n
                    );
                    out[y * nx + x] = buf[k];
                }
            }
        }
    }
}
