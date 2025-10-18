defmodule CompilerInfoMacro do
  @moduledoc """
  Defines a macro to print and save compile-time information to a randomly named .ex file.
  """

  defmacro print_compile_info() do
    # 获取当前时间戳和模块信息
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    output_file = "#{random_name}.ex"

    # 编译时信息
    info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      compile_info: Macro.Env.stacktrace(__CALLER__)
    }

    # 将信息保存到随机命名的文件
    file_content = """
    # Compile-time information generated at: #{timestamp}
    # Module: #{inspect(module)}
    # File: #{file}
    # Line: #{line}

    compile_info = #{inspect(info)}
    IO.puts("Compile-time information:")
    IO.inspect(compile_info)

    # Stacktrace information
    stacktrace = #{inspect(Macro.Env.stacktrace(__CALLER__))}
    IO.puts("Stacktrace:")
    IO.inspect(stacktrace)
    """
    File.write!(output_file, file_content)

    # 在编译时也打印信息
    quote do
      require Logger
      Logger.info("Compiling module: #{inspect(unquote(module))}")
      Logger.info("Compile time: #{unquote(timestamp)}")
      Logger.info("Saved compile info to: #{unquote(output_file)}")
      
      # 执行生成的文件内容
      Code.eval_file(unquote(output_file))
    end
  end
end