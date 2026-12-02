#include <iostream>
#include <iomanip>

int main()
{
    const char CATEGORIA{'A'};
    int NumComputadores{25};
    float Memoria{8.0f};
    double Custo{3499.90};
    bool bFuncionando{true};

    std::cout << std::boolalpha;

    std::cout << "--------------------------------------------" << '\n';
    std::cout << "- Variável CATEGORIA.: " << CATEGORIA << '\n';
    std::cout << "- Tamanho (bytes)....: " << sizeof(CATEGORIA) << '\n';
    std::cout << "- Endereço em memória: " << (void *)&CATEGORIA << '\n';
    std::cout << "--------------------------------------------" << '\n';
    std::cout << "- Variável NumComputadores: " << NumComputadores << '\n';
    std::cout << "- Tamanho (bytes).........: " << sizeof(NumComputadores) << '\n';
    std::cout << "- Endereço em memória.....: " << &NumComputadores << '\n';
    std::cout << "--------------------------------------------" << '\n';
    std::cout << "- Variável Memoria...: " << Memoria << '\n';
    std::cout << "- Tamanho (bytes)....: " << sizeof(Memoria) << '\n';
    std::cout << "- Endereço em memória: " << &Memoria << '\n';
    std::cout << "--------------------------------------------" << '\n';
    std::cout << "- Variável Custo.....: " << std::fixed << std::setprecision(2) << Custo << '\n';
    std::cout << "- Tamanho (bytes)....: " << sizeof(Custo) << '\n';
    std::cout << "- Endereço em memória: " << &Custo << '\n';
    std::cout << "--------------------------------------------" << '\n';
    std::cout << "- Variável bFuncionando: " << bFuncionando << '\n';
    std::cout << "- Tamanho (bytes)......: " << sizeof(bFuncionando) << '\n';
    std::cout << "- Endereço em memória..: " << (void *)&bFuncionando << '\n';
    std::cout << "--------------------------------------------" << '\n';

    std::cin.get();
    return 0;
}