#include <iostream>
#include <string>
#include <unordered_map>
#include <optional>

class KeyValueStore {
private:
    std::unordered_map<std::string, std::string> data_;

public:
    void put(const std::string& key, const std::string& value) {
        data_[key] = value;
    }

    std::optional<std::string> get(const std::string& key) const {
        auto it = data_.find(key);
        if (it == data_.end()) return std::nullopt;
        return it->second;
    }

    bool remove(const std::string& key) {
        return data_.erase(key) > 0;
    }

    size_t count() const {
        return data_.size();
    }
};

int main() {
    KeyValueStore store;
    store.put("env", "sandbox_v1");
    store.put("owner", "ablutd2-sketch");
    store.put("co_owner", "przerail7");

    std::cout << "Liczba wpisow: " << store.count() << "\n";
    if (auto val = store.get("owner")) {
        std::cout << "Owner: " << *val << "\n";
    }
    store.remove("env");
    std::cout << "Po usunieciu 'env': " << store.count() << "\n";
    return 0;
}
