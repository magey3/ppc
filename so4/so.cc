#include <omp.h>

#include <algorithm>
#include <vector>

typedef unsigned long long data_t;

static inline void parallel_merge(
    data_t *a_start,
    data_t *a_end,
    data_t *b_start,
    data_t *b_end,
    data_t *dst,
    int block_size
) {
    // this function does a little clever trick where it finds ways to
    // split up the already sorted blocks even further which does the final,
    // almost single threaded merges that are most expensive in parallel
    //
    // it does this by finding a corresponding pivot in both blocks
    // and merges the left and right parts in parallel

    int a_len = static_cast<int>(a_end - a_start);
    int b_len = static_cast<int>(b_end - b_start);

    if (a_len + b_len <= 2 * block_size) {
        std::merge(a_start, a_end, b_start, b_end, dst);
        return;
    }

    if (a_len < b_len) {
        parallel_merge(b_start, b_end, a_start, a_end, dst, block_size);
        return;
    }

    data_t *a_pivot = a_start + a_len / 2;
    data_t *b_pivot = std::lower_bound(b_start, b_end, *a_pivot);

    data_t *dst_pivot = dst + (a_pivot - a_start) + (b_pivot - b_start);

    *dst_pivot = *a_pivot;

#pragma omp task
    parallel_merge(a_start, a_pivot, b_start, b_pivot, dst, block_size);

#pragma omp task
    parallel_merge(
        a_pivot + 1,
        a_end,
        b_pivot,
        b_end,
        dst_pivot + 1,
        block_size
    );

#pragma omp taskwait
}

static inline void
mergesort(data_t *begin, data_t *end, data_t *temp, int block_size) {
    int n = static_cast<int>(end - begin);

    if (n <= block_size) {
        std::sort(begin, end);
        return;
    }

    data_t *mid = begin + n / 2;
    data_t *temp_mid = temp + (mid - begin);

#pragma omp task
    mergesort(begin, mid, temp, block_size);

#pragma omp task
    mergesort(mid, end, temp_mid, block_size);

#pragma omp taskwait

    parallel_merge(begin, mid, mid, end, temp, block_size);

    std::copy(temp, temp + n, begin);
}

void psort(int n, data_t *data) {
    if (n <= 1) {
        return;
    }

    int p = omp_get_max_threads();
    // the scale slightly improves performance because it creaes more tasks
    // in the later merge phases which increases the abysmal thread utilization
    const int scale_factor = 4;
    int block_size = std::max(1, n / (scale_factor * p));

    std::vector<data_t> temp(n);

#pragma omp parallel
    {
#pragma omp single
        mergesort(data, data + n, temp.data(), block_size);
    }
}
