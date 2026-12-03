#include <iostream>
#include <string>

struct ParsedUrl {
    std::string protocol;
    std::string host;
    std::string port;
    std::string path;
};

ParsedUrl parseUrl(const std::string& url) {
    ParsedUrl result{"http", "", "80", "/"};
    size_t pos = 0;

    // 1. Protokol (np. https://)
    auto protoEnd = url.find("://");
    if (protoEnd != std::string::npos) {
        result.protocol = url.substr(0, protoEnd);
        if (result.protocol == "https") result.port = "443";
        pos = protoEnd + 3;
    }

    // 2. Sciezka (np. /api/v1/status)
    auto pathStart = url.find('/', pos);
    std::string hostPort;
    if (pathStart != std::string::npos) {
        hostPort = url.substr(pos, pathStart - pos);
        result.path = url.substr(pathStart);
    } else {
        hostPort = url.substr(pos);
    }

    // 3. Host i opcjonalny port (np. sandbox.local:8080)
    auto portSep = hostPort.find(':');
    if (portSep != std::string::npos) {
        result.host = hostPort.substr(0, portSep);
        result.port = hostPort.substr(portSep + 1);
    } else {
        result.host = hostPort;
    }

    return result;
}

int main() {
    auto parsed = parseUrl("https://sandbox.local");
    std::cout << "Protokol: " << parsed.protocol << "\n";
    std::cout << "Host:     " << parsed.host << "\n";
    std::cout << "Port:     " << parsed.port << "\n";
    std::cout << "Sciezka:  " << parsed.path << "\n";
    return 0;
}
