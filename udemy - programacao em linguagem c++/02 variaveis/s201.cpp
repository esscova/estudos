#include <iostream>
#include <iomanip>

int main()
{
    int     numero1{1};
    float   numero2{2.0f};
    double  numero3{3.0};
    char    caractere{'c'};
    bool    boleano{true};

    std::cout << std::boolalpha << std::left;

    std::cout << "\n"
              << std::setw(8) << "Tipo"  << std::setw(10) << "Valor" << "Tamanho\n";
    std::cout << std::setw(8) << "int"    << "[" << std::setw(4) << numero1   << "] " << std::setw(4) << sizeof(numero1)   << " Bytes\n";
    std::cout << std::setw(8) << "float"  << "[" << std::setw(4) << numero2   << "] " << std::setw(4) << sizeof(numero2)   << " Bytes\n";
    std::cout << std::setw(8) << "double" << "[" << std::setw(4) << numero3   << "] " << std::setw(4) << sizeof(numero3)   << " Bytes\n";
    std::cout << std::setw(8) << "char"   << "[" << std::setw(4) << caractere << "] " << std::setw(4) << sizeof(caractere) << " Bytes\n";
    std::cout << std::setw(8) << "bool"   << "[" << std::setw(4) << boleano   << "] " << std::setw(4) << sizeof(boleano)   << " Bytes\n";

    std::cin.get();
    return 0;
}