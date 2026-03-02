// Test program for Prob01 - Fibonacci using XADD
#include <iostream>
#include <cstdint>

// External assembly function
extern "C" uint64_t fibonacci(uint64_t n);

int main() {
    std::cout << "Fibonacci Numbers using XADD instruction:\n";
    std::cout << "==========================================\n\n";
    
    // Test Fibonacci for n = 0 to 15
    for (uint64_t i = 0; i <= 15; i++) {
        uint64_t result = fibonacci(i);
        std::cout << "fibonacci(" << i << ") = " << result << "\n";
    }
    
    return 0;
}
