#include <immintrin.h>
#include <stdint.h>
#include <stdio.h>

struct Result {
  float avg[3];
};

/*
This is the function you need to implement. Quick reference:
- x coordinates: 0 <= x < nx
- y coordinates: 0 <= y < ny
- horizontal position: 0 <= x0 < x1 <= nx
- vertical position: 0 <= y0 < y1 <= ny
- color components: 0 <= c < 3
- input: data[c + 3 * x + 3 * nx * y]
- output: avg[c]
*/
Result calculate(int ny, int nx, const float *data, int y0, int x0, int y1,
                 int x1) {
  Result result{{0.0f, 0.0f, 0.0f}};

  double cs[3] = {0.0f, 0.0f, 0.0f};

  __m512d acc[3] = {
      _mm512_setzero_pd(),
      _mm512_setzero_pd(),
      _mm512_setzero_pd(),
  };

  for (int y = y0; y < y1; ++y) {
    int x = x0;
    for (; x + 8 <= x1; x += 8) {
      int i = 3 * x + 3 * nx * y;

      __m256 f[3];
      for (int k = 0; k < 3; k++) {
        f[k] = _mm256_loadu_ps(data + i + k * 8);
      }

      for (int k = 0; k < 3; k++) {
        __m512d d = _mm512_cvtps_pd(f[k]);
        acc[k] = _mm512_add_pd(acc[k], d);
      }
    }
    for (; x < x1; x++) {
      for (int c = 0; c < 3; c++) {
        int i = c + 3 * x + 3 * nx * y;
        cs[c] += data[i];
      }
    }
  }

  alignas(64) double tmp[3][8];
  for (int k = 0; k < 3; ++k) {
    _mm512_storeu_pd(tmp[k], acc[k]);
  }

  for (int c = 0; c < 3; ++c) {
    for (int k = 0; k < 3; ++k) {
      for (int lane = 0; lane < 8; ++lane) {
        int pos = k * 8 + lane;
        if (pos % 3 == c) {
          cs[c] += tmp[k][lane];
        }
      }
    }
  }

  // not sure why this doesn't work exactly
  // uint32_t mask_base = 0b001001001001001001001001;
  // for (int c = 0; c < 3; c++) {
  //  for (int k = 0; k < 3; k++) {
  //    __mmask8 mask = ((mask_base << c) >> ((2 - k) * 8)) & 0xFF;

  //    cs[c] += _mm512_mask_reduce_add_pd(mask, acc[k]);
  //  }
  //}

  for (int c = 0; c < 3; c++) {
    result.avg[c] = (float)(cs[c] / (double)((x1 - x0) * (y1 - y0)));
  }

  return result;
}
