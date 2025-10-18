// 示例：如何使用过滤偶数的函数
const { filterEvenNumbersAndSave } = require('./filter_even_numbers');

// 示例1: 使用默认目录
console.log('示例1: 过滤数组 [1,2,3,4,5,6,7,8,9,10]');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const fileName1 = filterEvenNumbersAndSave(numbers1);
console.log(`保存的文件名: ${fileName1}\n`);

// 示例2: 指定目录（这里使用当前目录）
console.log('示例2: 过滤数组 [11,12,13,14,15,16,17,18,19,20]');
const numbers2 = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20];
const fileName2 = filterEvenNumbersAndSave(numbers2, './');
console.log(`保存的文件名: ${fileName2}\n`);

// 示例3: 包含负数的数组
console.log('示例3: 过滤数组 [-5,-4,-3,-2,-1,0,1,2,3,4,5]');
const numbers3 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const fileName3 = filterEvenNumbersAndSave(numbers3);
console.log(`保存的文件名: ${fileName3}\n`);