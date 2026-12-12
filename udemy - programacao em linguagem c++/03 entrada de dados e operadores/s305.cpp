//secao 03 ex.05

#include <iostream>
int main()
{
    float num1{0.0f}, num2{0.0f}, num3{0.0f}, media{0.0f};
    
    std::cout << "Digite três números reais [separados por espaço]: ";
    std::cin >> num1 >> num2 >> num3;

    media = (num1 + num2 + num3) / 3;
    std::cout << "MEDIA: " << media << "\n";

    std::cin.ignore();
    std::cin.get();
    return 0;
}