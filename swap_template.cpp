#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数用于交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 9);
    
    std::stringstream ss;
    ss << "output_";
    for(int i = 0; i < 8; i++) {
        ss << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swapped_to_file(T& a, T& b, const std::string& description = "") {
    // 首先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件并写入结果
    std::ofstream file(filename);
    if(file.is_open()) {
        file << "Values after swap:\n";
        if(!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n";
        file.close();
        std::cout << "Swapped values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例1：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    save_swapped_to_file(x, y, "Integer swap example");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    std::cout << "\n";
    
    // 示例2：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    save_swapped_to_file(a, b, "Double swap example");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    std::cout << "\n";
    
    // 示例3：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_swapped_to_file(str1, str2, "String swap example");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}