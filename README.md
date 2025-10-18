# 过滤偶数并保存到文件

这个JavaScript模块提供了一个函数，用于过滤数组中的偶数并将其保存到随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 生成随机文件名以避免冲突
- 将过滤后的偶数保存为JSON格式文件
- 支持指定保存目录

## 文件说明

- `filter_even_numbers.js`: 主要功能模块
- `example_usage.js`: 使用示例

## 使用方法

```javascript
const { filterEvenNumbersAndSave } = require('./filter_even_numbers');

// 过滤数组中的偶数并保存到文件
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const fileName = filterEvenNumbersAndSave(numbers);
// 输出偶数: [2, 4, 6, 8, 10] 到一个随机命名的JSON文件
```

## 函数参数

- `array`: 包含数字的数组
- `directory` (可选): 保存文件的目录，默认为当前目录

## 返回值

返回生成的随机文件名。