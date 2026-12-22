//secao 4 ex5

#include <iostream>
#include <string>

int main()
{
    const std::string senha{"senha"};
    std::string senhaDigitada;

    std::cout << "Digite a senha: " << "\n";
    std::getline(std::cin, senhaDigitada); //getline pega espacos

    if(senha == senhaDigitada){
        std::cout << "Acesso permitido" << "\n";
    }else{
        std::cout << "Acesso negado" << "\n";
    }

    return 0;
}