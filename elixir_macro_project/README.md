# Elixir Compile-Time Info Macro

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## Files

- `macro_printer.ex`: Contains the `MacroPrinter` module with the `print_compile_info/1` macro
- `example.exs`: Example usage of the macro
- `compile_info_*.ex`: Generated files with random names containing compile-time information

## The Macro

The `print_compile_info/1` macro captures the following information at compile time:

- Compile time (using `DateTime.utc_now()`)
- Module name (using `__CALLER__.module`)
- File name (using `__CALLER__.file`)
- Line number (using `__CALLER__.line`)
- Custom message passed to the macro

It then:

1. Saves this information to a randomly named `.ex` file in the current directory
2. Prints the information to the console during compilation

## How to Use

1. Create a new Elixir project or use an existing one
2. Copy the `macro_printer.ex` file to your project
3. Require the `MacroPrinter` module in your code
4. Call the `print_compile_info/1` macro with a message

```elixir
defmodule ExampleModule do
  require MacroPrinter

  # This will print compile-time info and save it to a random file
  MacroPrinter.print_compile_info("This is a test message")

  def hello do
    "Hello"
  end
end
```

## Generated Files

The macro creates files with names in the format `compile_info_xxxxxxxxxxxxxxxx.ex`, where each `x` is a hexadecimal digit. Each file contains:

- Comments with the compile-time information
- A `CompileInfo` module with a function to retrieve the information

## Example Output

When compiling code that uses the macro, you'll see output like:

```
Compile-time info saved to: /path/to/your/project/compile_info_a1b2c3d4e5f67890.ex
Compile-time info: This is a test message | Module: ExampleModule | File: example.exs | Line: 5 | Time: 2023-06-15T10:30:45Z
```

And a new file will be created with content like:

```elixir
# Compile-time information generated at 2023-06-15T10:30:45Z
# Module: ExampleModule
# File: example.exs
# Line: 5

defmodule CompileInfo do
  def get_info do
    %{
      compile_time: ~U[2023-06-15 10:30:45.123456Z],
      module: ExampleModule,
      file: "example.exs",
      line: 5,
      message: "This is a test message"
    }
  end
end
```