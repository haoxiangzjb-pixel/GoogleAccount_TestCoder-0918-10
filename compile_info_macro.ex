defmodule CompileInfo do
  defmacro print_and_save_compile_info do
    # Get compile-time information
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    
    # Generate a random filename
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "#{random_name}.ex"
    
    # Compile-time information to save
    compile_info = %{
      module: module,
      file: file,
      line: line,
      timestamp: DateTime.utc_now(),
      node: Node.self()
    }
    
    # Format the information as Elixir code
    content = """
    # Compile-time Information
    # Generated at: #{compile_info.timestamp}
    # Module: #{inspect(compile_info.module)}
    # File: #{compile_info.file}
    # Line: #{compile_info.line}
    # Node: #{inspect(compile_info.node)}
    
    defmodule CompileInfoData do
      def get_info do
        unquote(Macro.escape(compile_info))
      end
    end
    """
    
    # Write the information to the randomly named file
    File.write!(filename, content)
    
    # Print the compile-time information at compile time
    IO.puts("Compile-time information:")
    IO.puts("  Module: #{inspect(compile_info.module)}")
    IO.puts("  File: #{file}")
    IO.puts("  Line: #{line}")
    IO.puts("  Generated file: #{filename}")
    IO.puts("  Timestamp: #{compile_info.timestamp}")
    
    # Return a quote that does nothing at runtime
    quote do
      # This will be inserted at the call site
      :compile_info_saved
    end
  end
end

# Example usage
defmodule ExampleModule do
  require CompileInfo
  
  # Use the macro
  CompileInfo.print_and_save_compile_info()
  
  def test_function do
    :example
  end
end