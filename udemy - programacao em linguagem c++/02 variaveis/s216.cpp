#include <iostream>
int main()
{
    const int NUM_VIDAS{10};
    std::cout << "Valor de NUM_VIDAS: " << NUM_VIDAS << '\n';
    // NUM_VIDAS = 5; não é permitido alterar constantes

    return 0;
}
// erro de read-only variable