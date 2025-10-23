defmodule GreetingModule do
  @doc """
  A simple greeting function that returns a friendly message
  """
  def greet(name) do
    "Hello, #{name}! Welcome to Elixir!"
  end

  @doc """
  A default greeting function with a default name
  """
  def greet do
    greet("World")
  end
end