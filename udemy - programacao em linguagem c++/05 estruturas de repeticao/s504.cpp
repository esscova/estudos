//secao 5 ex04

#include <iostream>
int main() 
{
    int cont{0};
    while (cont <= 50)
    {
        if(cont % 2 != 0){
            std::cout << cont << "\n";
        }
        cont++;
    }
    
    return 0;
}