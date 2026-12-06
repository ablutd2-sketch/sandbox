#include <iostream>
#include <queue>
#include <string>
#include <vector>

struct ScheduledTask {
    int priority;
    std::string name;

    bool operator<(const ScheduledTask& other) const {
        return priority < other.priority; // Wyzszy priorytet na szczycie
    }
};

int main() {
    std::priority_queue<ScheduledTask> pq;
    pq.push({1, "Czyszczenie logow tymczasowych"});
    pq.push({10, "Krytyczny backup bazy"});
    pq.push({5, "Wysylka raportu na Discord"});

    std::cout << "=== KOLEJKA WYKONANIA ZADAN ===\n";
    while (!pq.empty()) {
        auto task = pq.top();
        pq.pop();
        std::cout << "[Priorytet " << task.priority << "] " << task.name << "\n";
    }
    return 0;
}
