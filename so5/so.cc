#include <omp.h>

#include <algorithm>
#include <cmath>

typedef unsigned long long data_t;

static int partition(data_t *arr, int low, int high) {
    int mid = low + (high - low) / 2;
    if (arr[low] > arr[mid])
        std::swap(arr[low], arr[mid]);
    if (arr[low] > arr[high])
        std::swap(arr[low], arr[high]);
    if (arr[mid] > arr[high])
        std::swap(arr[mid], arr[high]);

    data_t pivot = arr[mid];
    std::swap(arr[mid], arr[high]);

    auto it = std::partition(arr + low, arr + high, [pivot](data_t x) {
        return x < pivot;
    });
    std::swap(*it, arr[high]);
    return it - arr;
}

static void quicksort_parallel(data_t *arr, int low, int high, int depth) {
    if (low >= high)
        return;

    if (depth <= 0) {
        std::sort(arr + low, arr + high + 1);
        return;
    }

    int pi = partition(arr, low, high);

#pragma omp task
    quicksort_parallel(arr, low, pi - 1, depth - 1);

#pragma omp task
    quicksort_parallel(arr, pi + 1, high, depth - 1);
}

void psort(int n, data_t *data) {
    if (n <= 1 || data == nullptr)
        return;

    int p = omp_get_max_threads();
    int depth = std::log2(p * 16) + 1;

#pragma omp parallel
    {
#pragma omp single
        quicksort_parallel(data, 0, n - 1, depth);
    }
}
