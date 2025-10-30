/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回只包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        // 检查元素是否为数字且为偶数
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @returns {string} - 随机文件名
 */
function generateRandomFileName() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.js';
}

/**
 * 将过滤偶数的函数保存到随机命名的文件中
 * @param {string} outputDir - 输出目录，默认为当前目录
 */
function saveFilterFunctionToRandomFile(outputDir = '.') {
    const fs = require('fs');
    const path = require('path');
    
    // 生成随机文件名
    const randomFileName = generateRandomFileName();
    const filePath = path.join(outputDir, randomFileName);
    
    // 函数代码字符串，使用字符串拼接避免嵌套模板字符串问题
    const functionCode = 
`/**\\n * 过滤数组中的偶数\\n * @param {number[]} arr - 输入的数字数组\\n * @returns {number[]} - 返回只包含偶数的新数组\\n */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        // 检查元素是否为数字且为偶数
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// 导出函数（如果在Node.js环境中）
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { filterEvenNumbers };
}`;

    // 写入文件
    fs.writeFileSync(filePath, functionCode);
    
    console.log('函数已保存到文件: ' + filePath);
    return filePath;
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const evenNumbers = filterEvenNumbers(numbers);
console.log('原数组:', numbers);
console.log('偶数:', evenNumbers);

// 保存函数到随机命名的文件
const savedFilePath = saveFilterFunctionToRandomFile('/workspace');
console.log('完成！过滤函数已保存到:', savedFilePath);