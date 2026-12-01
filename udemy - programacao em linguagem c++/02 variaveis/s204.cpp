#include <iostream>
#include <iomanip>
int main() {
    float numFloat{0.1f};
    double numDouble{0.1}; 
    
    std::cout << std::setprecision(20);
    std::cout << "Float : " << numFloat  << "\n";
    std::cout << "Double: " << numDouble << "\n";

    std::cin.get();
    return 0;
}

// o valor impresso não é 0.1 em nenhum dos dois
// 0.1 é uma dizima logo com um número finito de bits é guardada a aproximação mais proxima possivel