#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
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
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "output_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swapped_values(T& a, T& b, const std::string& filename) {
    // 先交换值
    swap_values(a, b);
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swapped values:\n";
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 重载版本：不修改原值，仅保存到文件
template<typename T>
void save_swapped_values_to_file(const T& a, const T& b, const std::string& filename) {
    T temp_a = a;
    T temp_b = b;
    
    // 交换临时变量的值
    swap_values(temp_a, temp_b);
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Original values:\n";
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n\n";
        file << "Swapped values:\n";
        file << "First value: " << temp_a << "\n";
        file << "Second value: " << temp_b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    std::string filename1 = generate_random_filename(".txt");
    save_swapped_values(x, y, filename1);
    
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap: a = " << a << ", b = " << b << std::endl;
    
    std::string filename2 = generate_random_filename(".txt");
    save_swapped_values_to_file(a, b, filename2);
    
    std::cout << "Original values still: a = " << a << ", b = " << b << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    std::string filename3 = generate_random_filename(".txt");
    save_swapped_values_to_file(str1, str2, filename3);
    
    std::cout << "Original strings still: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}