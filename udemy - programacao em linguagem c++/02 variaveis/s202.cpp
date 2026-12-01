#include <iostream>

int main()
{
    bool valor1 = 2;
    bool valor2 = -5;
    bool valor3 = 0.0;
    bool valor4 = 0.1;
    bool valor5 = '\0';

    std::cout << std::boolalpha; //exibir valores bool como true ou false inves de 1 ou 0

    std::cout << "valor 2     - [ " << valor1 << " ]\n";
    std::cout << "valor -5    - [ " << valor2 << " ]\n";
    std::cout << "valor 0.0   - [ " << valor3 << " ]\n";
    std::cout << "valor 0.1   - [ " << valor4 << " ]\n";
    std::cout << "valor '\\0'  - [ " << valor5 << " ]\n";

    std::cin.get();
    return 0;
}