#include <iostream>
#include <clocale>

int main()
{
    std::setlocale(LC_ALL, "");
    std::wcout << L"Caracteres: \u00E1, \u00E7, \u00E3, \u00EA, \u20AC\n";
    return 0;
}