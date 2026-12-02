#include <iostream>

int main()
{
    const int NUM_VIDAS{10};
    int TotalDeVidas{};

    TotalDeVidas = NUM_VIDAS;
    std::cout << "Total de Vidas [atribuido]: " << TotalDeVidas << '\n';

    TotalDeVidas = 2;
    std::cout << "Total de Vidas [alterado]: " << TotalDeVidas << '\n';
    std::cout << "NUM_VIDAS: " << NUM_VIDAS << '\n';

    return 0;
}