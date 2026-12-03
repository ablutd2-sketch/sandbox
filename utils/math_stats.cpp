#include <iostream>
#include <vector>
#include <algorithm>
#include <numeric>

struct StatsResult {
    double average;
    double minVal;
    double maxVal;
};

StatsResult calculateStats(const std::vector<double>& numbers) {
    double sum = std::accumulate(numbers.begin(), numbers.end(), 0.0);
    auto [minIt, maxIt] = std::minmax_element(numbers.begin(), numbers.end());
    return { sum / numbers.size(), *minIt, *maxIt };
}

int main() {
    std::vector<double> latencies = {18.5, 45.0, 16.2, 62.1, 42.0};
    StatsResult res = calculateStats(latencies);

    std::cout << "Srednia: " << res.average << " ms\n";
    std::cout << "Min:     " << res.minVal << " ms\n";
    std::cout << "Max:     " << res.maxVal << " ms\n";
    return 0;
}
