#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 9);
    
    std::stringstream ss;
    ss << "output_";
    
    // 生成10位随机数字作为文件名
    for(int i = 0; i < 10; ++i) {
        ss << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValues(const T& a, const T& b, const std::string& description = "") {
    // 创建临时变量用于交换
    T temp_a = a;
    T temp_b = b;
    
    // 交换值
    swapValues(temp_a, temp_b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName();
    
    // 写入文件
    std::ofstream file(filename);
    if(file.is_open()) {
        if(!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "After swap:" << std::endl;
        file << "First value: " << temp_a << std::endl;
        file << "Second value: " << temp_b << std::endl;
        file.close();
        
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 重载版本，直接将交换后的值保存到文件（修改原始值）
template<typename T>
std::string swapAndSave(T& a, T& b, const std::string& description = "") {
    // 交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName();
    
    // 写入文件
    std::ofstream file(filename);
    if(file.is_open()) {
        if(!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "After swap:" << std::endl;
        file << "First value: " << a << std::endl;
        file << "Second value: " << b << std::endl;
        file.close();
        
        std::cout << "Swapped values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
}

// 示例使用
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    saveSwappedValues(x, y, "Integer swap example");
    std::cout << "Original values unchanged: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    std::string filename = swapAndSave(a, b, "Double swap example");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    std::cout << "Swapped values saved to: " << filename << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveSwappedValues(str1, str2, "String swap example");
    std::cout << "Original values unchanged: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}