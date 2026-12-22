//secao 4 ex6

#include <iostream>

int main()
{
    bool bTemDinheiro{true}, bCarroPronto{true}, bTemTempo{true};

    //Se houver dinheiro, carro pronto e tempo disponível, exiba "Viagem confirmada!".
    if (bTemDinheiro && bCarroPronto && bTemTempo){
        std::cout << "Viagem confirmada" << "\n";
    }
    
    //Se não houver dinheiro, exiba "Viagem cancelada: dinheiro insuficiente!".
    else if (!bTemDinheiro){
        std::cout << "Viagem cancelada: dinheiro insuficiente" << "\n";
    }

    //Se houver dinheiro, mas o carro não estiver pronto, exiba "Viagem adiada: carro indisponível!".
    else if(bTemDinheiro && !bCarroPronto){
        std::cout << "Viagem adiada: carro indisponível" << "\n";
    }

    //Se houver dinheiro e carro pronto, mas não houver tempo, exiba "Viagem adiada: tempo insuficiente!".
    else if(bTemDinheiro && bCarroPronto && !bTemTempo){
        std::cout << "Viagem adiada: tempo insuficiente" << "\n";
    }
    return 0;
}