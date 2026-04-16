package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
	"strings"
)

// Функция для поиска максимальной длины
func findMaxLength(binaryString string, k int) int {
	maxLen := 0
	left := 0
	zeroCount := 0

	for right := 0; right < len(binaryString); right++ {
		// Если встретили ноль
		if binaryString[right] == '0' {
			zeroCount++
		}

		// Если нулей больше k — сдвигаем левую границу
		for zeroCount > k {
			if binaryString[left] == '0' {
				zeroCount--
			}
			left++
		}

		// Обновляем максимум
		currentLen := right - left + 1
		if currentLen > maxLen {
			maxLen = currentLen
		}
	}

	return maxLen
}

func main() {
	reader := bufio.NewReader(os.Stdin)

	var binaryString string

	// Валидация бинарной строки
	for {
		fmt.Print("Введите бинарную строку (только 0 и 1): ")
		input, _ := reader.ReadString('\n')
		input = strings.TrimSpace(input)

		isValid := true
		for _, c := range input {
			if c != '0' && c != '1' {
				isValid = false
				break
			}
		}

		if isValid && len(input) > 0 {
			binaryString = input
			break
		}

		fmt.Println("Ошибка: строка должна содержать только 0 или 1.")
	}

	var k int

	// Валидация числа K
	for {
		fmt.Print("Введите число K (K >= 0): ")
		input, _ := reader.ReadString('\n')
		input = strings.TrimSpace(input)

		value, err := strconv.Atoi(input)
		if err == nil && value >= 0 {
			k = value
			break
		}

		fmt.Println("Ошибка: введите целое неотрицательное число.")
	}

	result := findMaxLength(binaryString, k)
	fmt.Println("Максимальная длина:", result)
}