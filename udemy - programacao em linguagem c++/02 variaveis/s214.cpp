#include <iostream>
#include <clocale>

int main ()
{
    std::setlocale(LC_ALL, "");
    char c ='Ç';
    wchar_t wc = L'ç';
    std::cout << sizeof(c) << '\n';
    std::cout << sizeof(wc) << '\n';
    return 0;
}