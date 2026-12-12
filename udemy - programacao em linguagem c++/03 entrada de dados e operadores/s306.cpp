//secao 03 ex.06

#include <iostream>

int main()
{
    int num1{0}, num2{0}, num3{0}, mediaInt{0};
    float mediaFloat{0.0f};

    std::cout << "Digite três números inteiros [separados por espaço]: ";
    std::cin >> num1 >> num2 >> num3;

    mediaInt = (num1 + num2 + num3) / 3;
    mediaFloat = (num1 + num2 + num3) / 3.0f;

    std::cout << "\n--------------------------------\n";
    std::cout << "MEDIA INT  : " << mediaInt << "\n";
    std::cout << "MEDIA FLOAT: " << mediaFloat << "\n";
    std::cout << "--------------------------------\n";

    std::cin.ignore();
    std::cin.get();
    return 0;
}