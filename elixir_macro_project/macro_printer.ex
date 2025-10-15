defmodule MacroPrinter do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(message) do
    # 获取编译时信息
    compile_time = DateTime.utc_now()
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module

    # 生成随机文件名
    random_name = generate_random_filename()
    file_path = Path.join(File.cwd!(), random_name <> ".ex")

    # 创建包含编译信息的文件内容
    file_content = """
    # Compile-time information generated at #{DateTime.to_iso8601(compile_time)}
    # Module: #{inspect(module)}
    # File: #{file}
    # Line: #{line}
    
    defmodule CompileInfo do
      def get_info do
        %{
          compile_time: #{inspect(compile_time)},
          module: #{inspect(module)},
          file: #{inspect(file)},
          line: #{line},
          message: #{inspect(message)}
        }
      end
    end
    """

    # 写入文件
    File.write!(file_path, file_content)
    IO.puts("Compile-time info saved to: #{file_path}")

    # 在编译时也打印信息
    quote do
      IO.puts([
        "Compile-time info: ",
        unquote(message),
        " | Module: ",
        inspect(unquote(module)),
        " | File: ",
        unquote(file),
        " | Line: ",
        unquote(line),
        " | Time: ",
        unquote(DateTime.to_iso8601(compile_time))
      ])
    end
  end

  defp generate_random_filename do
    # 生成随机字符串作为文件名
    :crypto.strong_rand_bytes(16)
    |> Base.encode16(case: :lower)
    |> String.slice(0, 16)
    |> (fn s -> "compile_info_#{s}" end).()
  end
end