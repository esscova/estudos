#include <iostream>
int main (){

    short numShort{1};
    int numInt{1};
    long numLong{1};
    long long numLongLong{1};
    unsigned int numUnsigned{1};

    std::cout << "Short: " << sizeof(numShort) << '\n';
    std::cout << "Int: " << sizeof(numInt) << '\n';
    std::cout << "Long: " << sizeof(numLong) << '\n';
    std::cout << "Long Long: " << sizeof(numLongLong) << '\n';
    std::cout << "Unsigned int: " << sizeof(numUnsigned) << '\n';
    std::cin.get();
    return 0;
}

// short menor que int
// long e long long são maiores
// unsigned igual