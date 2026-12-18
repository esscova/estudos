// secao 03 ex 13
#include <iostream>

int main()
{
    int num1{10}, num2{20};

    std::cout << "Num1 inicial: " << num1
              << "\nNum2 inicial: " << num2 << '\n';

    num1 = num2++;

    std::cout << "\nApos num1 = num2++:\n";
    std::cout << "Num1: " << num1 << '\n';
    std::cout << "Num2: " << num2 << '\n';

    num1 = ++num2;

    std::cout << "\nApos num1 = ++num2:\n";
    std::cout << "Num1: " << num1 << '\n';
    std::cout << "Num2: " << num2 << '\n';

    std::cin.get();
    return 0;
}
