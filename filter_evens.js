const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [outputDir='./'] - 输出目录路径，默认为当前目录
 * @returns {string} 保存文件的完整路径
 */
function filterEvenNumbersAndSave(arr, outputDir = './') {
    // 验证输入是否为数组
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是数组');
    }

    // 过滤偶数
    const evenNumbers = arr.filter(num => typeof num === 'number' && num % 2 === 0);

    // 生成随机文件名
    const randomName = Math.random().toString(36).substring(2, 15) + 
                       Math.random().toString(36).substring(2, 15);
    const fileName = `even_numbers_${randomName}.json`;
    
    // 确保输出目录存在
    if (!fs.existsSync(outputDir)) {
        fs.mkdirSync(outputDir, { recursive: true });
    }

    // 构建完整文件路径
    const filePath = path.join(outputDir, fileName);

    // 将结果写入文件
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2), 'utf8');

    console.log(`已过滤 ${evenNumbers.length} 个偶数`);
    console.log(`结果已保存到: ${filePath}`);

    return filePath;
}

// 示例使用
if (require.main === module) {
    // 测试数据
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    
    try {
        const savedFile = filterEvenNumbersAndSave(testArray);
        console.log('\n原数组:', testArray);
        console.log('过滤后的偶数:', JSON.parse(fs.readFileSync(savedFile, 'utf8')));
    } catch (error) {
        console.error('发生错误:', error.message);
    }
}

module.exports = { filterEvenNumbersAndSave };
