#include <iostream>
#include <iomanip>

int main()
{
    float  numFloat{3.14159265358979323846f};
    double numDouble{3.14159265358979323846};

    std::cout << std::setprecision(20);
    std::cout << "Float : " << numFloat  << "\n";
    std::cout << "Double: " << numDouble << "\n";

    std::cin.get();
    return 0;
}

// os valores não são iguais, recebem o mesmo numero mas guardam aproximações diferentes
// sem setprecision o cout mostra 6 digitos para ambos
// o float usa 4bytes e o double 8, logo o double tem mais bits para fracionar e chega mais proximo do valor real