# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- 在编译时捕获模块信息、文件路径、行号和时间戳
- 生成包含编译时信息的随机命名.ex文件
- 在编译期间打印信息到控制台

## 宏定义

`CompilerInfoMacro.print_compile_info/0` 宏收集以下信息：
- 模块名称
- 文件路径
- 行号
- 编译时间戳
- 堆栈跟踪信息

## 使用方法

```elixir
defmodule MyModule do
  require CompilerInfoMacro
  
  # 使用宏来打印和保存编译时信息
  CompilerInfoMacro.print_compile_info()
  
  def my_function do
    "Hello World"
  end
end
```

## 工作原理

1. 当宏被调用时，它会收集当前编译环境的信息
2. 生成一个随机文件名（使用16字节随机数据的十六进制编码）
3. 将收集到的信息写入到这个随机命名的.ex文件中
4. 在编译期间记录信息到日志

## 示例

运行示例文件：

```bash
elixir example_usage.exs
```

这将创建两个随机命名的.ex文件，其中包含编译时信息。