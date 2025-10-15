# 引入宏定义
Code.require_file("macro_printer.ex")

# 使用宏的示例模块
defmodule ExampleModule do
  require MacroPrinter

  # 调用宏，这将在编译时执行并保存信息到随机命名的文件
  MacroPrinter.print_compile_info("This is a test message from ExampleModule")

  def hello do
    "Hello from ExampleModule"
  end
end

# 另一个使用宏的示例
defmodule AnotherModule do
  require MacroPrinter

  MacroPrinter.print_compile_info("Another compile-time message")

  def world do
    "World from AnotherModule"
  end
end

# 执行一些运行时代码
IO.puts("Runtime: ExampleModule says #{ExampleModule.hello()}")
IO.puts("Runtime: AnotherModule says #{AnotherModule.world()}")