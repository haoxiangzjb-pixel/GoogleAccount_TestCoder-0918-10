#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间戳和随机数生成唯一文件名
    auto time_now = std::time(nullptr);
    std::string filename = "swap_result_" + std::to_string(time_now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result File\n";
        file << "================\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value A after swap: " << a << "\n";
        file << "Value B after swap: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例1：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    saveSwapResult(x, y, "Integer swap example");
    std::cout << "After swap in function: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例2：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    saveSwapResult(a, b, "Double swap example");
    std::cout << "After swap in function: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例3：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveSwapResult(str1, str2, "String swap example");
    std::cout << "After swap in function: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}