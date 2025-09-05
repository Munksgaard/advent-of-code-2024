import AOC

aoc 2024, 2 do
  @moduledoc """
  https://adventofcode.com/2024/day/2
  """

  @doc """
      iex> p1(example_string())
  """
  def p1(input) do
    reports =
      input
      |> String.trim()
      |> String.split("\n")
      |> Enum.map(fn levels -> levels |> String.split() |> Enum.map(&String.to_integer/1) end)

    Enum.filter(reports, fn report ->
      diffs = Enum.zip_with(report, Enum.drop(report, 1), &Kernel.-/2)

      Enum.all?(diffs, &(1 <= &1 and &1 <= 3)) or
        Enum.all?(diffs, &(-3 <= &1 and &1 <= -1))
    end)
    |> length
  end

  @doc """
      iex> p2(example_string())
  """
  def p2(input) do
    reports =
      input
      |> String.trim()
      |> String.split("\n")
      |> Enum.map(fn levels -> levels |> String.split() |> Enum.map(&String.to_integer/1) end)

    Enum.filter(reports, fn report ->
      diffs = Enum.zip_with(report, Enum.drop(report, 1), &Kernel.-/2)

      case diffs |> Enum.split_with(&(&1 >= 0)) |> dbg do
        {[_positive], negatives} ->
          negatives |> Enum.all?(&(-3 <= &1 and &1 <= -1)) |> dbg

        {[], negatives} ->
          negatives |> Enum.all?(&(-3 <= &1 and &1 <= -1)) |> dbg

        {positives, []} ->
          positives |> Enum.all?(&(1 <= &1 and &1 <= 3)) |> dbg

        {positives, [_negative]} ->
          positives |> Enum.all?(&(1 <= &1 and &1 <= 3)) |> dbg

        _x ->
          dbg(_x)
          false
      end
    end)
    |> length
  end
end
