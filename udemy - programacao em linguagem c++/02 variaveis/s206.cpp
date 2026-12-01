#include <iostream>
int main(){
    int numInt= 45.99;
    int caracter{'A'};
    char numChar{65};

    std::cout << "Número float em int: " << numInt << '\n'; // descarte do decimal
    std::cout << "Caracter em int: " << caracter << '\n'; // convertido para int conforme codigo da tabela de caracteres
    std::cout << "Número int em caracter: " << numChar << '\n'; // convertido para caracter conforme codigo da tabela de caracteres
    std::cin.get();
    return 0;
}