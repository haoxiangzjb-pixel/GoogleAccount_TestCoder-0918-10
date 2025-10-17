#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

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
    
    // 使用时间戳和随机数生成唯一文件名
    std::time_t now = std::time(0);
    std::string filename = "swap_output_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string save_swap_result(T& a, T& b, const std::string& var_name_a = "a", const std::string& var_name_b = "b") {
    // 首先执行交换
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件并写入结果
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result:\n";
        file << var_name_a << " = " << a << "\n";
        file << var_name_b << " = " << b << "\n";
        file.close();
        std::cout << "Swap result saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Unable to open file for writing: " << filename << std::endl;
        return "";
    }
}

// 重载版本：允许不执行交换，只保存当前值
template<typename T>
std::string save_current_values(const T& a, const T& b, const std::string& var_name_a = "a", const std::string& var_name_b = "b") {
    std::string filename = generate_random_filename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Current Values:\n";
        file << var_name_a << " = " << a << "\n";
        file << var_name_b << " = " << b << "\n";
        file.close();
        std::cout << "Current values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Unable to open file for writing: " << filename << std::endl;
        return "";
    }
}

int main() {
    // 示例：整数交换
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    std::string file1 = save_swap_result(x, y, "x", "y");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    std::cout << std::endl;
    
    // 示例：浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    std::string file2 = save_swap_result(a, b, "a", "b");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    std::cout << std::endl;
    
    // 示例：字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    std::string file3 = save_swap_result(str1, str2, "str1", "str2");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}