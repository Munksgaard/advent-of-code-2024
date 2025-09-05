import AOC

aoc 2024, 1 do
  @moduledoc """
  https://adventofcode.com/2024/day/1
  """

  @doc """
      iex> p1(example_string())
  """
  def p1(input) do
    {list1, list2} =
      input
      |> String.trim()
      |> String.split("\n")
      |> Enum.map(&String.split/1)
      |> Enum.map(fn [x, y] -> {String.to_integer(x), String.to_integer(y)} end)
      |> Enum.unzip()

    list1
    |> Enum.sort()
    |> Enum.zip(Enum.sort(list2))
    |> Enum.map(fn {x, y} -> abs(x - y) end)
    |> Enum.sum()
  end

  @doc """
      iex> p2(example_string())
  """
  def p2(input) do
    {list1, list2} =
      input
      |> String.trim()
      |> String.split("\n")
      |> Enum.map(&String.split/1)
      |> Enum.map(fn [x, y] -> {String.to_integer(x), String.to_integer(y)} end)
      |> Enum.unzip()

    hist = Enum.reduce(list2, Map.new(), fn x, acc -> Map.update(acc, x, 1, &(&1 + 1)) end)

    list1
    |> Enum.map(&(Map.get(hist, &1, 0) * &1))
    |> Enum.sum()
  end
end
