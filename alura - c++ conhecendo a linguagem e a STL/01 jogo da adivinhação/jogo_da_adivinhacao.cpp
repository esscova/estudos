
#include <iostream>
#include <cctype>

int main()
{
    char dificuldade;
    int tentativas{0};

    std::cout << "-------------------------------------" << "\n";
    std::cout << "- BEM VINDOS AO JOGO DA ADIVINHAÇÃO -" << "\n";
    std::cout << "-------------------------------------" << "\n";

    std::cout << "Escolha seu nível de dificuldade" << "\n";
    std::cout << "Fácil [F] Médio [M] Difícil [D]" << "\n";
    
    std::cin >> dificuldade;
    dificuldade = std::toupper(dificuldade);

    switch (dificuldade)
    {
    case 'F':
        tentativas = 10;
        break;
    case 'M':
        tentativas = 5;
        break;
    case 'D':
        tentativas = 3;
        break;
    default:
        std::cout << "Valor inválido.";
        break;
    }
    return 0;
}