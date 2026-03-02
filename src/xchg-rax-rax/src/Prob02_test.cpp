#include <iostream>
#include <cstdint>

extern "C" std::uint64_t prob02_bool(std::int64_t x);

int main() {
    const std::int64_t tests[] = {-5, -1, 0, 1, 2, 42};

    std::cout << "Prob02: neg/sbb/neg boolean normalize\n";
    std::cout << "input -> output\n";

    for (std::int64_t value : tests) {
        std::uint64_t result = prob02_bool(value);
        std::cout << value << " -> " << result << "\n";
    }

    return 0;
}
