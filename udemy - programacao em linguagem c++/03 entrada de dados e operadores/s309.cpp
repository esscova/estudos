// secao 3 ex.09

#include <iostream>
int main()
{
    double Numero{0.0};
    
    std::cout << "Digite um número real: ";
    std::cin >> Numero;

    bool res1{((Numero > 100) && (Numero != 0))};
    bool res2{(((Numero == 100) || (Numero > 200)) && (Numero < 1000))};

    std::cout << "Resultado da primeira expressão: " << res1 << "\n";
    std::cout << "Resultado da segunda expressão: " << res2 << "\n";

    std::cin.ignore();
    std::cin.get();
    return 0;
}