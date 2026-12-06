#include <stdio.h>
#include <time.h>
#include <stdint.h>

int main(void) {
    clock_t start = clock();

    volatile uint64_t acc = 0;
    for (uint64_t i = 0; i < 5000000ULL; i++) {
        acc += (i ^ 0x5A5A);
    }

    clock_t end = clock();
    double elapsed_ms = ((double)(end - start) / CLOCKS_PER_SEC) * 1000.0;

    printf("Wynik kontrolny: %llu\n", (unsigned long long)acc);
    printf("Czas wykonania (5M iteracji): %.2f ms\n", elapsed_ms);
    return 0;
}
