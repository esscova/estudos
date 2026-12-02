#include <iostream>
#include <clocale>

int main()
{
    std::setlocale(LC_ALL, "");

    wchar_t simbolo1 = L'\u2600'; // ☀ 
    wchar_t simbolo2 = L'\u2605'; // ★ 
    wchar_t simbolo3 = L'\u2665'; // ♥ 

    std::wcout << simbolo1 << L' ' << simbolo2 << L' ' << simbolo3 << L'\n';

    return 0;
}