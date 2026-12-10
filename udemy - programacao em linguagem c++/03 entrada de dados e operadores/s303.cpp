//secao 3 ex.3
#include <iostream>
int main()
{
    int num1{0}, num2{0}, soma{0}, subtracao{0}, multiplicacao{0}, divisao{0}, resto{0};
    
    std::cout << "Digite dois números separados por espaço: " <<"\n";
    std::cin >> num1 >> num2;
    
    soma = num1 + num2;
    subtracao = num1 - num2;
    multiplicacao = num1 * num2;
    divisao = num1/num2;
    resto = num1%num2;

    std::cout << "===OPERAÇÕES===" << "\n";
    std::cout << "Soma: " << soma << "\n";
    std::cout << "Subtração: " << subtracao << "\n";
    std::cout << "Multiplicacao: " << multiplicacao << "\n";
    std::cout << "Divisao: " << divisao << "\n";
    std::cout << "Resto: " << resto << "\n";
    
    std::cin.get();
    return 0;
}