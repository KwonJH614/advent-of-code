import gleam/dict
import gleam/int
import gleam/list
import gleam/string
import gleam/result
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("inputs/day01.txt")

  let assert Ok(numbers) =
    input
    |> string.trim
    |> string.split("\n")
    |> list.try_map(int.parse)

  let counts =
    list.fold(numbers, dict.new(), fn(acc, x) {
      let count = dict.get(acc, x) |> result.unwrap(0)
      dict.insert(acc, x, count + 1)
    })

  let result =
    counts
    |> dict.fold([], fn(acc, id, freq) {
      acc
      |> list.prepend(#(id, freq))
      |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
      // part 2
      // |> list.reverse()
      |> list.take(3)
    })
    |> list.fold(1, fn(acc, x) { acc * x.0 })

  echo result
}
