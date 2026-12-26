//secao 5 ex.6

#include <iostream>
int main()
{
    int soma{0};
    for (int i = 1; i <= 100; i++){
        soma += i;
    }
    
    std::cout << "A soma dos numeros de 1 ate 100 e: " << soma << '\n';
    return 0;
}