#include <iostream>
#include <cmath>

struct Vec3 {
    double x, y, z;

    double length() const {
        return std::sqrt(x * x + y * y + z * z);
    }

    Vec3 normalize() const {
        double len = length();
        if (len == 0.0) return {0.0, 0.0, 0.0};
        return {x / len, y / len, z / len};
    }

    double dot(const Vec3& other) const {
        return x * other.x + y * other.y + z * other.z;
    }
};

int main() {
    Vec3 a{3.0, 4.0, 0.0};
    Vec3 b{1.0, 0.0, 0.0};
    Vec3 norm = a.normalize();

    std::cout << "Dlugosc wektora A: " << a.length() << "\n";
    std::cout << "Znormalizowany A:  (" << norm.x << ", " << norm.y << ", " << norm.z << ")\n";
    std::cout << "Iloczyn skalarny:  " << a.dot(b) << "\n";
    return 0;
}
