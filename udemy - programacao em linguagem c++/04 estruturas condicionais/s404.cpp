//secao 4 ex04

#include <iostream>
#include <string>

int main() {
    double nota{0.0};

    std::cout << "Digite sua nota (0 a 10): ";
    std::cin >> nota;

    if (nota < 0.0 || nota > 10.0) {
        std::cout << "A nota deve estar entre 0 e 10.\n";
        return 1; //encerrar
    }

    std::string status = (nota >= 7.0) ? "Aprovado" : "Reprovado";
    std::cout << "Nota: " << nota << " - Situacao: " << status << "\n";

    return 0;
}
