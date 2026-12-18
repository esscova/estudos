//secao 03 ex 12
#include <cstdio>
#include <iostream>

int main()
{
    float numFloat{15.7568f};

    std::printf("Float com 4 casas: %.4f\n", numFloat);
    std::printf("Float com 0 casas: %.0f\n", numFloat);

    std::cin.get();
    return 0;
}
