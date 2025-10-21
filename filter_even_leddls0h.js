/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} 包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

/**
 * 将过滤后的偶数数组保存到文件
 * @param {number[]} arr - 输入的数字数组
 * @param {string} filename - 要保存的文件名
 */
function saveEvenNumbersToFile(arr, filename) {
    const evenNumbers = filterEvenNumbers(arr);
    const fs = require('fs');
    
    // 将偶数数组转换为JSON字符串
    const data = JSON.stringify(evenNumbers, null, 2);
    
    // 写入文件
    fs.writeFileSync(filename, data, 'utf8');
    console.log(`偶数数组已保存到文件: ${filename}`);
    console.log(`过滤出 ${evenNumbers.length} 个偶数:`, evenNumbers);
}

// 示例使用
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const randomFileName = 'even_numbers_' + Math.random().toString(36).substring(2, 10) + '.json';

saveEvenNumbersToFile(numbers, randomFileName);

// 导出函数以便在其他地方使用
module.exports = { filterEvenNumbers, saveEvenNumbersToFile };