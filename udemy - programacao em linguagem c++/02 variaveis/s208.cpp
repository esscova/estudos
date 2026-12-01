#include <iostream>

int main()
{
    int idade{43};
    float altura{1.85f};
    char inicialNome{'W'};
    bool maiorIdade{true};

    std::cout << std::boolalpha;
    std::cout << "Dados Pessoais" << '\n';
    std::cout << "\t- Inicial do nome: " << inicialNome << '\n';
    std::cout << "\t- Idade: " << idade << '\n';
    std::cout << "\t- Altura: " << altura << 'm' << '\n';
    std::cout << "\t- Maior? " << maiorIdade << '\n';

    std::cin.get();
    return 0;
}