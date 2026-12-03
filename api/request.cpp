#include <iostream>
#include <string>
#include <curl/curl.h>

// Funkcja pomocnicza do zapisywania odpowiedzi z serwera do stringa
size_t WriteCallback(void* contents, size_t size, size_t nmemb, std::string* output) {
    size_t totalSize = size * nmemb;
    output->append(static_cast<char*>(contents), totalSize);
    return totalSize;
}

int main() {
    CURL* curl = curl_easy_init();
    std::string response;

    if (curl) {
        // Przykładowy adres testowego API
        curl_easy_setopt(curl, CURLOPT_URL, "https://typicode.com");
        curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, WriteCallback);
        curl_easy_setopt(curl, CURLOPT_WRITEDATA, &response);

        CURLcode res = curl_easy_perform(curl);

        if (res == CURLE_OK) {
            std::cout << "Odpowiedz API:\n" << response << std::endl;
        } else {
            std::cerr << "Blad zapytania: " << curl_easy_strerror(res) << std::endl;
        }

        curl_easy_cleanup(curl);
    }

    return 0;
}
