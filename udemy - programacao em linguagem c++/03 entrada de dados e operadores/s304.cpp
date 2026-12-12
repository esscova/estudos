//secao 3 ex.04

#include <iostream>
int main()
{
    float f1{0.0f}, f2{0.0f};
    int i1{0}, i2{0};

    std::cout << "Digite dois números reais separados por espaço: ";
    std::cin >> f1 >> f2;

    std::cout << "Digite dois números inteiros separados por espaço: ";
    std::cin >> i1 >> i2;

    float divisaoFloat = f1 / f2;
    int divisaoInt = i1 / i2;

    std::cout << "\n--------------------------------\n";
    std::cout << "FLOAT: " << f1 << " / " << f2 << " = " << divisaoFloat << "\n";
    std::cout << "INT  : " << i1 << " / " << i2 << " = " << divisaoInt << "\n";
    std::cout << "--------------------------------\n";

    std::cin.ignore();
    std::cin.get();
    return 0;
}