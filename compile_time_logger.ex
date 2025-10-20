defmodule CompileTimeLogger do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro log_compile_info(message) do
    # 获取当前时间戳用于生成唯一文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/compile_log_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{message}")

    # 准备要写入文件的内容
    content = """
    # 编译日志 - #{DateTime.utc_now()}
    # 信息: #{message}
    # 文件: #{__CALLER__.file}
    # 行号: #{__CALLER__.line}
    
    # 编译时间: #{DateTime.utc_now()}
    # 模块: #{inspect(__CALLER__.module)}
    """

    # 将信息写入随机命名的文件
    File.write!(filename, content)
    IO.puts("编译信息已保存到: #{filename}")

    # 返回一个简单的表达式，宏本身不改变代码行为
    quote do
      unquote(message)
    end
  end

  defmacro log_compile_info(message, extra_info) do
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/compile_log_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{message}")
    IO.puts("额外信息: #{inspect(extra_info)}")

    # 准备要写入文件的内容
    content = """
    # 编译日志 - #{DateTime.utc_now()}
    # 信息: #{message}
    # 额外信息: #{inspect(extra_info)}
    # 文件: #{__CALLER__.file}
    # 行号: #{__CALLER__.line}
    
    # 编译时间: #{DateTime.utc_now()}
    # 模块: #{inspect(__CALLER__.module)}
    """

    # 将信息写入随机命名的文件
    File.write!(filename, content)
    IO.puts("编译信息已保存到: #{filename}")

    # 返回一个简单的表达式
    quote do
      {unquote(message), unquote(Macro.escape(extra_info))}
    end
  end
end