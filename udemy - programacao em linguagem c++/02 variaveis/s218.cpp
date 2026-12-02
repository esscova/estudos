#include <iostream>

int main()
{
    const double variavelDouble{2.0};
    const char variavelChar{'C'};
    const bool variavelBool{true};

    std::cout << std::boolalpha;

    std::cout << "===DOUBLE===\n";
    std::cout << "Valor   : " << variavelDouble << '\n';
    std::cout << "Tamanho : " << sizeof(variavelDouble) << '\n';
    std::cout << "Endereço: " << (void *)&variavelDouble << '\n';

    std::cout << "===CHAR===\n";
    std::cout << "Valor   : " << variavelChar << '\n';
    std::cout << "Tamanho : " << sizeof(variavelChar) << '\n';
    std::cout << "Endereço: " << (void *)&variavelChar << '\n';

    std::cout << "===BOOL===\n";
    std::cout << "Valor   : " << variavelBool << '\n';
    std::cout << "Tamanho : " << sizeof(variavelBool) << '\n';
    std::cout << "Endereço: " << (void *)&variavelBool << '\n';
    return 0;
}