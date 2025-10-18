# 引入宏定义
Code.require_file("compiler_info_macro.ex")

# 示例模块1
defmodule ExampleModule1 do
  require CompilerInfoMacro
  
  # 使用宏来打印和保存编译时信息
  CompilerInfoMacro.print_compile_info()
  
  def hello do
    "Hello from ExampleModule1"
  end
end

# 示例模块2
defmodule ExampleModule2 do
  require CompilerInfoMacro
  
  # 使用宏来打印和保存编译时信息
  CompilerInfoMacro.print_compile_info()
  
  def world do
    "World from ExampleModule2"
  end
end

# 运行一些函数来展示模块已编译
IO.puts(ExampleModule1.hello())
IO.puts(ExampleModule2.world())

IO.puts("All modules compiled with compile-time info macro.")