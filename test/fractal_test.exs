defmodule FractalTest do
  use ExUnit.Case
  doctest Fractal

  test "greets the world" do
    assert Fractal.hello() == :world
  end
end
