//secao 5 ex05

#include <iostream>

int main()
{
    int opcao;
    std::cout << "=====INGRESSOS=====" << "\n";
    do{
        std::cout << "[ 1 ] Para comprar ingresso de meia-entrada." << "\n";
        std::cout << "[ 2 ] Para comprar ingresso de inteira." << "\n";
        std::cout << "[ 3 ] Sair do menu" << "\n";
        std::cout << "Escolha uma opção\n";
        std::cin >> opcao;

        switch (opcao) {
            case 1:
                std::cout << "Voce selecionou: Ingresso de meia-entrada.\n";
                break;
            case 2:
                std::cout << "Voce selecionou: Ingresso de inteira.\n";
                break;
            case 3:
                std::cout << "Saindo do menu...\n";
                break;
            default:
                std::cout << "Opcao invalida! Tente novamente.\n";
                break;
        }
    }while (opcao != 3);
    
    return 0;
}