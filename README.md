# 偶数过滤器

这个JavaScript模块提供了一个函数，用于从数组中过滤偶数并将结果保存到随机命名的文件中。

## 功能

- 从输入数组中过滤出偶数
- 将偶数保存到一个随机命名的JSON文件中
- 文件名格式为 `even_numbers_[时间戳]_[随机数].json`

## 函数说明

### `filterEvenNumbersAndSave(array, directory = '/workspace')`

- `array`: 输入的数字数组
- `directory`: 可选参数，指定保存文件的目录（默认为 `/workspace`）
- 返回值: 生成的文件路径

## 使用示例

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例数组
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// 过滤偶数并保存到文件
const filePath = filterEvenNumbersAndSave(numbers);
// 输出: [2, 4, 6, 8, 10]
```

## 文件输出

函数会创建一个包含偶数数组的JSON文件，例如：

```json
[
  2,
  4,
  6,
  8,
  10
]
```