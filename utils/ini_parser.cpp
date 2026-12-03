#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>

using IniData = std::unordered_map<std::string, std::unordered_map<std::string, std::string>>;

IniData parseIni(const std::string& content) {
    IniData result;
    std::istringstream stream(content);
    std::string line, currentSection = "default";

    while (std::getline(stream, line)) {
        if (line.empty() || line[0] == ';' || line[0] == '#') continue;

        if (line.front() == '[' && line.back() == ']') {
            currentSection = line.substr(1, line.size() - 2);
        } else {
            auto delimiterPos = line.find('=');
            if (delimiterPos != std::string::npos) {
                std::string key = line.substr(0, delimiterPos);
                std::string value = line.substr(delimiterPos + 1);
                result[currentSection][key] = value;
            }
        }
    }
    return result;
}

int main() {
    std::string rawConfig =
        "[server]\n"
        "host=127.0.0.1\n"
        "port=9000\n"
        "[sandbox]\n"
        "version=1.1.0\n";

    auto config = parseIni(rawConfig);
    std::cout << "Host: " << config["server"]["host"] << "\n";
    std::cout << "Wersja: " << config["sandbox"]["version"] << "\n";
    return 0;
}
