#include <iostream>

int main()
{
    int a = 10;
    int b = 25;
    int c;

    std::cout << "Antes da troca" << std::endl;
    std::cout << "A: " << a << std::endl;
    std::cout << "B: " << b << std::endl;

    c = a;
    a = b;
    b = c;

    std::cout << "Depois da troca" << std::endl;
    std::cout << "A: " << a << std::endl;
    std::cout << "B: " << b << std::endl;

    std::cin.get();
    return 0;
}