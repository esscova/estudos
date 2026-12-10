// secao 3 ex 02
#include <iostream>
int main()
{
    int num1{0}, num2{0}, num3{0}, num4{0}, soma{0};
    
    std::cout << "Digite quatro números separados por espaço2: " <<"\n";
    std::cin >> num1 >> num2 >> num3 >> num4;
    
    soma = num1 + num2 + num3 + num4;
    std::cout << "SOMA: " <<soma<<"\n";
    return 0;
}