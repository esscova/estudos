#include <iostream>
int main () {
    char c = '3';

    std::cout << "Exibindo como caracter: " << c << '\n';
    std::cout << "Exibindo como número  : " << static_cast<int>(c) << '\n';
    std::cin.get();
    return 0;
}

// ao ser exibido como número é impresso seu codigo na tabela de caracteres