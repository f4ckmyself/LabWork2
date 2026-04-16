#include <iostream>
#include <string>
#include <algorithm>

using namespace std;

// Функция для поиска максимальной длины
int findMaxLength(const string& binaryString, int k) {
    int maxLen = 0;
    int left = 0;
    int zeroCount = 0;

    for (int right = 0; right < binaryString.length(); ++right) {
        // Если встретили ноль, увеличиваем счетчик замен
        if (binaryString[right] == '0') {
            zeroCount++;
        }

        // Если замен больше K, сужаем окно слева
        while (zeroCount > k) {
            if (binaryString[left] == '0') {
                zeroCount--;
            }
            left++;
        }

        // Обновляем максимальную длину текущего окна
        maxLen = max(maxLen, right - left + 1);
    }

    return maxLen;
}

int main() {
    string binaryString;
    int k;

    // Защита от "дурака" на любые символы, отличные от 0 и 1
    while (true) {
        cout << "Введите бинарную строку (только 0 и 1): ";
        cin >> binaryString;

        bool isValid = true;
        for (char c : binaryString) {
            if (c != '0' && c != '1') {
                isValid = false;
                break;
            }
        }

        if (isValid) break;
        cout << "Ошибка: строка должна содержать только 0 или 1." << endl;
    }

    // Защита от "дурака" на число K
    while (true) {
        cout << "Введите число K (K >= 0): ";
        if (cin >> k && k >= 0) {
            break;
        } else {
            cout << "Ошибка: введите целое неотрицательное число." << endl;
            cin.clear(); // Сброс флага ошибки
            cin.ignore(10000, '\n'); // Очистка буфера
        }
    }

    int result = findMaxLength(binaryString, k);
    cout << "Максимальная длина: " << result << endl;

    return 0;
}