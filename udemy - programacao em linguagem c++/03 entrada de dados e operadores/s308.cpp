// secao 3 ex. 08

#include <iostream>
int main()
{
    int num1{2}, num2{2};
    
    std::cout << "Operadores" << "\n";
    std::cout <<  num1 << " != " << num2 << " : " << (num1 != num2) << "\n";
    std::cout <<  num1 << " == " << num2 << " : " << (num1 == num2) << "\n";
    std::cout <<  num1 << " > " << num2 << "  : " << (num1 > num2) << "\n";
    std::cout <<  num1 << " < " << num2 << "  : " << (num1 < num2) << "\n";
    std::cout <<  num1 << " >= " << num2 << " : " << (num1 >= num2) << "\n";
    std::cout <<  num1 << " <= " << num2 << " : " << (num1 <= num2) << "\n";
    
    std::cin.get();
    return 0;
}