//secao 4 ex.2

#include <iostream>
int main()
{
    int dia;
    std::cout << "---------------------\n"
              << " - Escolha um dia - \n"
              << "---------------------\n"
              << "Segunda-feira     [1]\n"
              << "Terça-feira       [2]\n"
              << "Quarta-feira      [3]\n"
              << "Quinta-feira      [4]\n"
              << "Sexta-feira       [5]\n";
    std::cin >> dia;

    switch (dia)
    {
        case 1:
            std::cout << "Você escolheu segunda-feira" << "\n";
            break;
        case 2:
            std::cout << "Você escolheu terca-feira" << "\n";
            break;
        case 3:
            std::cout << "Você escolheu quarta-feira" << "\n";
            break;
        case 4:
            std::cout << "Você escolheu quinta-feira" << "\n";
            break;
        case 5:
            std::cout << "Você escolheu sexta-feira" << "\n";
            break;
        default:
            std::cout << "Opção inválida" << "\n";
            break;
    }
    return 0;
}