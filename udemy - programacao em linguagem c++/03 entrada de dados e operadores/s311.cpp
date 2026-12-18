//secao 03 ex.11
#include <cstdio>
#include <iostream>
#include <string>

int main()
{
    int numInt{10};
    float numFloat{15.75f};
    char letra{'a'};
    std::string palavra{"opa"};

    std::printf(
        "Numero inteiro: %d\n"
        "Numero flutuante: %.2f\n"
        "Caractere: %c\n"
        "String: %s\n",
        numInt, numFloat, letra, palavra.c_str()
    );

    std::cin.get();
    return 0;
}
