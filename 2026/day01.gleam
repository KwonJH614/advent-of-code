import gleam/dict
import gleam/int
import gleam/list
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(input) = simplifile.read("inputs/day01.txt")

  let assert Ok(numbers) =
    input
    |> string.trim
    |> string.split("\n")
    |> list.try_map(int.parse)

  let data = dict.new()

  let counts =
    list.fold(numbers, data, fn(acc, x) {
      case dict.get(acc, x) {
        Ok(value) -> {
          let count = value + 1
          dict.insert(acc, x, count)
        }

        Error(Nil) -> {
          dict.insert(acc, x, 1)
        }
      }
    })

  let result =
    counts
    |> dict.to_list
    |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
    |> list.take(3)
    |> list.map(fn(number) { number.0 })
    |> list.fold(1, fn(acc, x) { acc * x })

  echo result
}
