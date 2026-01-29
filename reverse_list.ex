defmodule ListUtils do
  @doc """
  Reverses a list.

  ## Examples

      iex> ListUtils.reverse([1, 2, 3])
      [3, 2, 1]

      iex> ListUtils.reverse([])
      []

      iex> ListUtils.reverse(["a", "b", "c"])
      ["c", "b", "a"]

  """
  def reverse(list), do: do_reverse(list, [])

  defp do_reverse([], acc), do: acc
  defp do_reverse([head | tail], acc), do: do_reverse(tail, [head | acc])
end
