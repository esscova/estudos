// secao 3 ex.10

#include <iostream>
#include <vector>

int main()
{
    std::vector<double> nums = {0, 100, 150, 1000};
    
    for(double num: nums){

        bool res1{((num > 100) && (num != 0))};
        bool res2{(((num == 100) || (num > 200)) && (num < 1000))};
        
        std::cout << "---------------------------------------" << "\n";
        std::cout << "Teste com: " << num << "\n";
        std::cout << "Resultado da primeira expressão: " << res1 << "\n";
        std::cout << "Resultado da segunda expressão: " << res2 << "\n";
    }

    std::cin.get();
    return 0;
}