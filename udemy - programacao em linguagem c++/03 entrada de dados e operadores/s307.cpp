// secao 3 ex. 07

#include <iostream>
int main()
{
    int num1{0}, num2{0};
    
    std::cout << "Digite o 1º número inteiro: " << "\n";
    std::cin >> num1;
    
    std::cout << "Digite o 2º número inteiro: " << "\n";
    std::cin >> num2;
    
    std::cout << "Operadores" << "\n";
    std::cout <<  num1 << " != " << num2 << " : " << (num1 != num2) << "\n";
    std::cout <<  num1 << " == " << num2 << " : " << (num1 == num2) << "\n";
    std::cout <<  num1 << " > " << num2 << "  : " << (num1 > num2) << "\n";
    std::cout <<  num1 << " < " << num2 << "  : " << (num1 < num2) << "\n";
    std::cout <<  num1 << " >= " << num2 << " : " << (num1 >= num2) << "\n";
    std::cout <<  num1 << " <= " << num2 << " : " << (num1 <= num2) << "\n";
    
    std::cin.ignore();
    std::cin.get();
    return 0;
}