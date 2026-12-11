#include <iostream>
#include <string>
#include <cctype>

std::string encodeRLE(const std::string& input) {
    if (input.empty()) return "";
    std::string encoded;
    int count = 1;

    for (size_t i = 1; i <= input.size(); ++i) {
        if (i < input.size() && input[i] == input[i - 1]) {
            count++;
        } else {
            encoded += std::to_string(count) + input[i - 1];
            count = 1;
        }
    }
    return encoded;
}

std::string decodeRLE(const std::string& encoded) {
    std::string decoded;
    std::string numStr;

    for (char ch : encoded) {
        if (std::isdigit(static_cast<unsigned char>(ch))) {
            numStr += ch;
        } else {
            int count = std::stoi(numStr);
            decoded.append(count, ch);
            numStr.clear();
        }
    }
    return decoded;
}

int main() {
    std::string raw = "AAAAABBBCCDAA";
    std::string comp = encodeRLE(raw);
    std::string decomp = decodeRLE(comp);

    std::cout << "Oryginal:      " << raw << "\n";
    std::cout << "Skompresowane: " << comp << "\n";
    std::cout << "Odkodowane:    " << decomp << "\n";
    return 0;
}
