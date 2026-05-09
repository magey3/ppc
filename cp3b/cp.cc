#include <immintrin.h>
#include <omp.h>
#include <xmmintrin.h>

#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <vector>

static inline __m256 swap1(__m256 x) {
    const __m256i idx = _mm256_setr_epi32(1, 0, 3, 2, 5, 4, 7, 6);
    return _mm256_permutevar8x32_ps(x, idx);
}

static inline __m256 swap2(__m256 x) {
    const __m256i idx = _mm256_setr_epi32(2, 3, 0, 1, 6, 7, 4, 5);
    return _mm256_permutevar8x32_ps(x, idx);
}

static inline __m256 swap4(__m256 x) {
    const __m256i idx = _mm256_setr_epi32(4, 5, 6, 7, 0, 1, 2, 3);
    return _mm256_permutevar8x32_ps(x, idx);
}

static inline void accumulate_8x8_block(
    const float *i_block,
    const float *j_block,
    int x_begin,
    int x_end,
    float *accumulator
) {
    __m256 vv000 = _mm256_load_ps(accumulator);
    __m256 vv001 = _mm256_load_ps(accumulator + 8);
    __m256 vv010 = _mm256_load_ps(accumulator + 16);
    __m256 vv011 = _mm256_load_ps(accumulator + 24);
    __m256 vv100 = _mm256_load_ps(accumulator + 32);
    __m256 vv101 = _mm256_load_ps(accumulator + 40);
    __m256 vv110 = _mm256_load_ps(accumulator + 48);
    __m256 vv111 = _mm256_load_ps(accumulator + 56);

    // this function is basically just week 2 material V5 and nothing special
    for (int x = x_begin; x < x_end; x++) {
        __m256 a000 = _mm256_load_ps(i_block + (size_t)x * 8);
        __m256 b000 = _mm256_load_ps(j_block + (size_t)x * 8);

        const int prefetch_amount = 12;
        _mm_prefetch(i_block + (size_t)(x + prefetch_amount) * 8, _MM_HINT_T0);
        _mm_prefetch(j_block + (size_t)(x + prefetch_amount) * 8, _MM_HINT_T0);

        __m256 a100 = swap4(a000);
        __m256 a010 = swap2(a000);
        __m256 a110 = swap2(a100);
        __m256 b001 = swap1(b000);

        vv000 = _mm256_fmadd_ps(a000, b000, vv000);
        vv001 = _mm256_fmadd_ps(a000, b001, vv001);
        vv010 = _mm256_fmadd_ps(a010, b000, vv010);
        vv011 = _mm256_fmadd_ps(a010, b001, vv011);
        vv100 = _mm256_fmadd_ps(a100, b000, vv100);
        vv101 = _mm256_fmadd_ps(a100, b001, vv101);
        vv110 = _mm256_fmadd_ps(a110, b000, vv110);
        vv111 = _mm256_fmadd_ps(a110, b001, vv111);
    }

    _mm256_store_ps(accumulator, vv000);
    _mm256_store_ps(accumulator + 8, vv001);
    _mm256_store_ps(accumulator + 16, vv010);
    _mm256_store_ps(accumulator + 24, vv011);
    _mm256_store_ps(accumulator + 32, vv100);
    _mm256_store_ps(accumulator + 40, vv101);
    _mm256_store_ps(accumulator + 48, vv110);
    _mm256_store_ps(accumulator + 56, vv111);
}

static inline void flush_8x8_tile(
    float *result,
    int ny,
    int bi,
    int bj,
    const float *accumulator
) {
    const int i0 = bi * 8;
    const int j0 = bj * 8;

    if (i0 >= ny || j0 >= ny) {
        return;
    }

    for (int c = 0; c < 8; c++) {
        const int j = j0 + c;
        if (j >= ny) {
            break;
        }

        for (int r = 0; r < 8; r++) {
            const int i = i0 + r;
            if (i >= ny) {
                break;
            }

            const int idx = ((r ^ c) * 8) + (c & 6) + (r & 1);
            result[(size_t)j * ny + i] = accumulator[idx];
        }
    }
}

static inline void
normalize_row(int y, int nx, const float *data, float *normalized) {
    __m512d sum = _mm512_setzero_pd();
    __m512d square_sum = _mm512_setzero_pd();

    int x = 0;
    for (; x + 7 < nx; x += 8) {
        __m256 d = _mm256_loadu_ps(data + (size_t)y * nx + x);
        __m512d dd = _mm512_cvtps_pd(d);
        sum = _mm512_add_pd(sum, dd);
        square_sum = _mm512_fmadd_pd(dd, dd, square_sum);
    }

    double final_sum = _mm512_reduce_add_pd(sum);
    double final_square_sum = _mm512_reduce_add_pd(square_sum);

    for (; x < nx; x++) {
        double d = data[(size_t)y * nx + x];
        final_sum += d;
        final_square_sum += d * d;
    }

    double mean = final_sum / (double)nx;
    double ss = final_square_sum - final_sum * final_sum / (double)nx;
    double norm = std::sqrt(std::max(0.0, ss));

    double scale = 1.0 / norm;
    double bias = -mean * scale;

    const int block = y >> 3;
    const int lane = y & 7;

    __m512d scale_v = _mm512_set1_pd(scale);
    __m512d bias_v = _mm512_set1_pd(bias);

    alignas(64) double tmp[8];

    x = 0;
    for (; x + 7 < nx; x += 8) {
        __m256 d = _mm256_loadu_ps(data + (size_t)y * nx + x);
        __m512d dd = _mm512_cvtps_pd(d);
        __m512d out = _mm512_fmadd_pd(dd, scale_v, bias_v);
        _mm512_store_pd(tmp, out);

        for (int i = 0; i < 8; i++) {
            size_t idx = ((size_t)block * nx + (x + i)) * 8 + lane;
            normalized[idx] = (float)tmp[i];
        }
    }

    for (; x < nx; x++) {
        double d = data[(size_t)y * nx + x];
        size_t idx = ((size_t)block * nx + x) * 8 + lane;
        normalized[idx] = (float)(d * scale + bias);
    }
}

void correlate(int ny, int nx, const float *data, float *result) {
    const int ij_block_block_size = 16;
    const int x_block_size = 64;

    const int nblocks = (ny + 7) / 8;
    const size_t normalized_elems = (size_t)nblocks * nx * 8;
    const size_t normalized_bytes_raw = normalized_elems * sizeof(float);
    const size_t normalized_bytes = (normalized_bytes_raw + 63u) & ~size_t(63u);

    // Now, I am aware we shouldn't manually allocate memory using new/delete,
    // but I feel that aligned_alloc is pretty necessary since the alternative
    // means creating a custom allocator for vector or using the magic
    // float8_t types or whatever.
    //
    // I don't really like those as it gets harder for me to think about what
    // is actually in a register vs in memory.
    //
    // So, aligned_alloc it is, please don't bully me.
    float *normalized =
        static_cast<float *>(std::aligned_alloc(64, normalized_bytes));

#pragma omp parallel
    {
        // schedule(static, 8) ensures that every thread gets to write a full 8
        // element block/column and I found that it does improve things
#pragma omp for schedule(static, 8)
        for (int y = 0; y < ny; y++) {
            normalize_row(y, nx, data, normalized);
        }

        float *accumulators = static_cast<float *>(std::aligned_alloc(
            64,
            ij_block_block_size * ij_block_block_size * 8 * 8 * sizeof(float)
        ));

        // This is pretty straightforward, every thread gets a block of blocks
        // and creates an accumulator array. Every single block computes a block
        // of (i, j) pairs using a magic vector kernel This is done in such a
        // way that we don't go over the entire row but compute only a part
        // (hence the accumulator array) this way we reuse a lot in L2 cache,
        // pretty sure I had like 99% L2 hit rate once (didn't do the math out
        // for this version) L1 is a lot trickier, haven't really managed to fit
        // anything in there and keep performance
#pragma omp for collapse(2)
        for (int bi0 = 0; bi0 < nblocks; bi0 += ij_block_block_size) {
            for (int bj0 = 0; bj0 <= bi0; bj0 += ij_block_block_size) {
                const int bi1 = std::min(nblocks, bi0 + ij_block_block_size);
                const int iblocks = bi1 - bi0;
                const int bj1 = std::min(nblocks, bj0 + ij_block_block_size);
                const int jblocks = bj1 - bj0;
                const bool is_diagonal = (bi0 == bj0);

                // zero out the accumulators before we start a new block
                std::memset(
                    accumulators,
                    0,
                    ij_block_block_size * ij_block_block_size * 8 * 8
                        * sizeof(float)
                );

                for (int x0 = 0; x0 < nx; x0 += x_block_size) {
                    const int x1 = std::min(nx, x0 + x_block_size);

                    for (int ii = 0; ii < iblocks; ii++) {
                        const int bi = bi0 + ii;
                        const float *i_block = normalized + (size_t)bi * nx * 8;

                        const int jj_lim = is_diagonal ? (ii + 1) : jblocks;
                        for (int jj = 0; jj < jj_lim; jj++) {
                            const int bj = bj0 + jj;
                            const float *j_block =
                                normalized + (size_t)bj * nx * 8;

                            accumulate_8x8_block(
                                i_block,
                                j_block,
                                x0,
                                x1,
                                accumulators
                                    + (ii * ij_block_block_size + jj) * 64
                            );
                        }
                    }
                }

                // flush the accumulators to the result buffer
                for (int ii = 0; ii < iblocks; ii++) {
                    const int bi = bi0 + ii;
                    const int jj_lim = is_diagonal ? (ii + 1) : jblocks;

                    for (int jj = 0; jj < jj_lim; jj++) {
                        const int bj = bj0 + jj;
                        flush_8x8_tile(
                            result,
                            ny,
                            bi,
                            bj,
                            accumulators + (ii * ij_block_block_size + jj) * 64
                        );
                    }
                }
            }
        }
        std::free(accumulators);
    }

    std::free(normalized);
}
