#include <iostream>
#include <utility>
#include <fstream>
#include <random>
#include <string>

// 模板函数：交换两个变量的值
template <typename T>
void swapValues(T& a, T& b) {
    T temp = std::move(a);
    a = std::move(b);
    b = std::move(temp);
}

// 生成随机文件名的辅助函数
std::string generateRandomFilename() {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    return "swap_result_" + std::to_string(dis(gen)) + ".txt";
}

int main() {
    // 测试整数交换
    int x = 10;
    int y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    swapValues(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;

    // 测试字符串交换
    std::string s1 = "Hello";
    std::string s2 = "World";
    std::cout << "Before swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    swapValues(s1, s2);
    std::cout << "After swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;

    // 生成随机文件名并保存结果
    std::string filename = generateRandomFilename();
    std::ofstream file(filename);
    
    if (file.is_open()) {
        file << "Swap Results" << std::endl;
        file << "============" << std::endl;
        file << "Integer swap: x = " << x << ", y = " << y << std::endl;
        file << "String swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;
        file.close();
        std::cout << "Results saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file for writing" << std::endl;
        return 1;
    }

    return 0;
}
