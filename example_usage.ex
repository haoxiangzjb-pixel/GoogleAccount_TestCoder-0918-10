defmodule ExampleModule do
  import CompileTimeLogger

  # 使用宏记录编译时信息
  log_compile_info("编译 ExampleModule")

  def hello do
    log_compile_info("进入 hello 函数定义")
    "Hello, World!"
  end

  def test_function do
    log_compile_info("测试函数", %{data: "example", count: 42})
    :ok
  end
end

# 在模块外使用宏
log_compile_info("这是在模块外的编译时信息")