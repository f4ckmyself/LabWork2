def find_max_length(binary_string, k):
    max_len = 0
    left = 0
    zero_count = 0

    for right in range(len(binary_string)):
        # Если встретили ноль, увеличиваем счетчик
        if binary_string[right] == '0':
            zero_count += 1

        # Если нулей больше k, сдвигаем левую границу
        while zero_count > k:
            if binary_string[left] == '0':
                zero_count -= 1
            left += 1

        # Обновляем максимальную длину
        max_len = max(max_len, right - left + 1)

    return max_len


# Защита от "дурака" на любые символы, отличные от 0 и 1
while True:
    binary_string = input("Введите бинарную строку (только 0 и 1): ")
    
    if all(c in '01' for c in binary_string):
        break
    else:
        print("Ошибка: строка должна содержать только 0 или 1.")

# Защита от "дурака" на число K
while True:
    try:
        k = int(input("Введите число K (K >= 0): "))
        if k >= 0:
            break
        else:
            print("Ошибка: введите целое неотрицательное число.")
    except ValueError:
        print("Ошибка: введите целое неотрицательное число.")

result = find_max_length(binary_string, k)
print("Максимальная длина:", result)