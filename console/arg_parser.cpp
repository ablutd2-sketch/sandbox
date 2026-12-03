#include <iostream>
#include <string>
#include <vector>
#include <unordered_map>

class ArgParser {
private:
    std::unordered_map<std::string, std::string> options_;
    std::vector<std::string> flags_;

public:
    void parse(const std::vector<std::string>& args) {
        for (const auto& arg : args) {
            if (arg.rfind("--", 0) == 0) {
                auto eqPos = arg.find('=');
                if (eqPos != std::string::npos) {
                    options_[arg.substr(2, eqPos - 2)] = arg.substr(eqPos + 1);
                } else {
                    flags_.push_back(arg.substr(2));
                }
            }
        }
    }

    bool hasFlag(const std::string& name) const {
        for (const auto& f : flags_) {
            if (f == name) return true;
        }
        return false;
    }

    std::string getOption(const std::string& name, const std::string& fallback = "") const {
        auto it = options_.find(name);
        return (it != options_.end()) ? it->second : fallback;
    }
};

int main() {
    std::vector<std::string> mockArgs = {"--verbose", "--port=9090", "--env=sandbox"};
    ArgParser parser;
    parser.parse(mockArgs);

    std::cout << "Tryb verbose: " << (parser.hasFlag("verbose") ? "TAK" : "NIE") << "\n";
    std::cout << "Port: " << parser.getOption("port", "80") << "\n";
    std::cout << "Srodowisko: " << parser.getOption("env", "prod") << "\n";
    return 0;
}
