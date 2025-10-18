# 引入宏定义
Code.require_file("compiler_info_macro.ex")

# 使用宏的示例模块
defmodule TestModule do
  require CompilerInfoMacro
  
  # 使用宏来打印和保存编译时信息
  CompilerInfoMacro.print_compile_info()
  
  def test_function do
    "This is a test function"
  end
end

# 编译模块
IO.puts("Module TestModule compiled with compile-time info macro.")