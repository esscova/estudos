
#include <iostream>

int main()
{
    char operacao;
    double num1{0.0}, num2{0.0};

    std::cout << "-------------------------\n"
              << " - Escolha uma operação - \n"
              << "-------------------------\n"
              << "SOMA                  [+]\n"
              << "SUBTRAÇÃO             [-]\n"
              << "MULTIPLICAÇÃO         [*]\n"
              << "DIVISÃO               [/]\n";

    std::cin >> operacao;

    std::cout << "Digite dois números separados por espaço:\n";
    std::cin >> num1 >> num2;

    switch (operacao)
    {
        case '+':
            std::cout << num1 << " + " << num2 << " = " << num1 + num2;
            break;

        case '-':
            std::cout << num1 << " - " << num2 << " = " << num1 - num2;
            break;

        case '*':
            std::cout << num1 << " X " << num2 << " = " << num1 * num2;
            break;

        case '/':
            if (num2 != 0) {
                std::cout << num1 << " / " << num2 << " = " << num1 / num2;
            } else {
                std::cout << "Erro: divisão por zero!";
            }
            break;

        default:
            std::cout << "Opção inválida!";
            break;
    }

    return 0;
}
