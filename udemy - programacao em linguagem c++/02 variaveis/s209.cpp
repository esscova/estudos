#include <iostream>
int main(){
    int num;
    num = 8;
    std::cout << "Valor da variável: " << num << std::endl;
    num = 83;
    std::cout << "Valor da variável: " << num << std::endl;
    return 0;
}
// A variável guarda apenas um valor por vez. Ao atribuir 83,
// o valor 8 é sobrescrito e não existe mais na variável.
