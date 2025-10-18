# Compile-time information generated at: 2025-10-18T05:10:17.500609Z
# Module: TestModule
# File: /workspace/test_macro.exs
# Line: 9

compile_info = unquote(Macro.escape(info))
IO.puts("Compile-time information:")
IO.inspect(compile_info)

# Stacktrace information
IO.puts("Stacktrace:")
IO.inspect(unquote(Macro.escape(Macro.Env.stacktrace(__CALLER__))))
