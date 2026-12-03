#include <iostream>
#include <vector>
#include <optional>

template <typename T>
class RingBuffer {
private:
    std::vector<T> buffer;
    size_t head = 0;
    size_t tail = 0;
    size_t count = 0;
    size_t capacity;

public:
    explicit RingBuffer(size_t cap) : buffer(cap), capacity(cap) {}

    bool push(const T& item) {
        if (count == capacity) {
            return false; // Bufor pelny
        }
        buffer[tail] = item;
        tail = (tail + 1) % capacity;
        count++;
        return true;
    }

    std::optional<T> pop() {
        if (count == 0) {
            return std::nullopt; // Bufor pusty
        }
        T item = buffer[head];
        head = (head + 1) % capacity;
        count--;
        return item;
    }

    size_t size() const { return count; }
};

int main() {
    RingBuffer<int> rb(3);
    rb.push(10);
    rb.push(20);
    rb.push(30);

    std::cout << "Proba dodania 4. elementu: " << (rb.push(40) ? "OK" : "PELNY") << "\n";

    while (auto val = rb.pop()) {
        std::cout << "Pobrano z bufora: " << *val << "\n";
    }

    return 0;
}
