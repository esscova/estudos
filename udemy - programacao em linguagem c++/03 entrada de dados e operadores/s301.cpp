#include <iostream>
int main()
{
    int num1{0}, num2{0}; //inicializada para n ter lixo de memoria
    std::cout<< "Digite o primeiro número: " << "\n";
    std::cin >> num1;

    std::cout << "Digite o segundo número: " << "\n";
    std::cin >> num2;

    std::cout << "\n---------------------\n";
    std::cout << "1º número digitado: " <<num1<<"\n";
    std::cout << "2º número digitado: " <<num2<<"\n";
    std::cout << "---------------------\n";
    return 0;
}