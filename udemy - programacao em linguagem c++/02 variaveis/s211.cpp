#include <iostream>

int main()
{
    int num;
    std::cout << "Sem inicializar: " << num << std::endl;

    num = {};
    std::cout << "Com {}: " << num << std::endl;

    std::cin.get();
    return 0;
}