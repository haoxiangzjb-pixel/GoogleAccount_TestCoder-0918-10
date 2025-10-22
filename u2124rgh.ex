defmodule Greeting do
  @moduledoc """
  A simple greeting module.
  """

  @doc """
  Greets a person by name.
  """
  def hello(name) do
    "Hello, #{name}!"
  end

  @doc """
  Simple greeting without a name.
  """
  def hello do
    "Hello, world!"
  end
end