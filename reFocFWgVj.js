/**\n * 过滤数组中的偶数\n * @param {number[]} arr - 输入的数字数组\n * @returns {number[]} - 返回只包含偶数的新数组\n */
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
}