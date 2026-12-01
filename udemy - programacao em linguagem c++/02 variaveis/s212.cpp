#include <iostream>

int main()
{
    // int x{3.5};   // erro de conversão
    int y = 3.5; // descarta a parte decimal

    std::cout << "y = " << y << std::endl;

    std::cin.get();
    return 0;
}