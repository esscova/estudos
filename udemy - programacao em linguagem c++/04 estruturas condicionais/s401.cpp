//secao 4 ex.01

#include <iostream>
int main()
{
    char letra;
    std::cout << "-------------------------\n"
              << "  - Escolha uma opção -\n"
              << "-------------------------\n"
              << "Comercial             [A]\n"
              << "Financeiro            [F]\n"
              << "Suporte Técnico       [S]\n"
              << "Cancelamento          [C]\n";

    std::cin >> letra;

    switch (letra)
    {
        case 'A':
            std::cout << "Redirecionando para Comercial" << "\n";
            break;
        case 'F':
            std::cout << "Redirecionando para Financeiro" << "\n";
            break;
        case 'S':
            std::cout << "Redirecionando para Suporte técnico" << "\n";
            break;
        case 'C':
            std::cout << "Redirecionando para o cancelamento" << "\n";
            break;
        default:
            std::cout << "Opção inválida" << "\n";
            break;
    }
    // std::cin.ignore();
    // std::cin.get();
    return 0;
}