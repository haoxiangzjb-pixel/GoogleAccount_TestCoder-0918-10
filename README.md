# Dart 网络数据获取示例

这个项目包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能说明

`network_data_fetcher.dart` 文件包含以下功能：

- `fetchNetworkDataAndSave()` - 异步获取网络数据并保存到随机命名的.dart文件
- `_generateRandomFileName()` - 生成随机文件名

## 如何运行

```bash
dart network_data_fetcher.dart
```

这将从示例API获取数据并保存到以 "data_" 开头的随机命名的.dart文件中。

## 依赖

此项目使用Dart标准库，无需额外依赖。