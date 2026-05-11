#include <iostream>

// 模板函数：交换两个变量的值
template <typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swapValues(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    // 测试浮点数交换
    double d1 = 3.14, d2 = 2.71;
    std::cout << "交换前: d1 = " << d1 << ", d2 = " << d2 << std::endl;
    swapValues(d1, d2);
    std::cout << "交换后: d1 = " << d1 << ", d2 = " << d2 << std::endl;

    // 测试字符串交换
    std::string s1 = "Hello", s2 = "World";
    std::cout << "交换前: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    swapValues(s1, s2);
    std::cout << "交换后: s1 = " << s1 << ", s2 = " << s2 << std::endl;

    return 0;
}
