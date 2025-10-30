#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& description = "") {
    // 交换值
    swap(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result\n";
        file << "=============\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 重载版本，允许指定自定义文件名
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& filename, const std::string& description) {
    // 交换值
    swap(a, b);
    
    // 保存到指定文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result\n";
        file << "=============\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    saveSwapResult(x, y, "Integer swap example");
    std::cout << "After swap in function: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    saveSwapResult(a, b, "Double swap example");
    std::cout << "After swap in function: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveSwapResult(str1, str2, "String swap example");
    std::cout << "After swap in function: str1 = " << str1 << ", str2 = " << str2 << std::endl << std::endl;
    
    // 使用自定义文件名
    int p = 100, q = 200;
    std::cout << "Before swap: p = " << p << ", q = " << q << std::endl;
    saveSwapResult(p, q, "custom_swap_result.txt", "Custom file name example");
    std::cout << "After swap in function: p = " << p << ", q = " << q << std::endl;
    
    return 0;
}