const readline = require('readline');

function findMaxLength(binaryString, k) {
    let maxLen = 0;
    let left = 0;
    let zeroCount = 0;

    for (let right = 0; right < binaryString.length; right++) {
        // Если встретили ноль
        if (binaryString[right] === '0') {
            zeroCount++;
        }

        // Если нулей больше k — сдвигаем левую границу
        while (zeroCount > k) {
            if (binaryString[left] === '0') {
                zeroCount--;
            }
            left++;
        }

        // Обновляем максимум
        maxLen = Math.max(maxLen, right - left + 1);
    }

    return maxLen;
}

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});

// Проверка бинарной строки
function askBinaryString() {
    return new Promise((resolve) => {
        rl.question("Введите бинарную строку (только 0 и 1): ", (input) => {
            if (/^[01]+$/.test(input)) {
                resolve(input);
            } else {
                console.log("Ошибка: строка должна содержать только 0 или 1.");
                resolve(askBinaryString());
            }
        });
    });
}

// Проверка числа K
function askK() {
    return new Promise((resolve) => {
        rl.question("Введите число K (K >= 0): ", (input) => {
            const k = Number(input);
            if (Number.isInteger(k) && k >= 0) {
                resolve(k);
            } else {
                console.log("Ошибка: введите целое неотрицательное число.");
                resolve(askK());
            }
        });
    });
}

// main
(async function main() {
    const binaryString = await askBinaryString();
    const k = await askK();

    const result = findMaxLength(binaryString, k);
    console.log("Максимальная длина:", result);

    rl.close();
})();