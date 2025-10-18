#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <ctime>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    return *std::max_element(arr.begin(), arr.end());
}

int main() {
    // Create a sample array
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8};
    
    try {
        int maxNum = findMax(numbers);
        std::cout << "Maximum number in the array: " << maxNum << std::endl;
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}