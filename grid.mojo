from std import random

comptime board = List[List[Int]]

@fieldwise_init
struct Grid(Copyable, Writable):
  var rows: Int
  var cols: Int
  var data: board

  @staticmethod
  def random(rows: Int, cols: Int) -> Self:
    random.seed()
    var board: board = []

    for _ in range(rows):
      var row_data: List[Int] = []
      for _ in range(cols):
        row_data.append(Int(random.random_si64(0, 1)))

      # transfer the row ownership to the list
      board.append(row_data^)

    # transfer the list ownership to the new structure
    return Self(rows, cols, board^)

  def write_to(self, mut writer: Some[Writer]):
    var str = String()

    for row in range(self.rows):
      for col in range(self.cols):
        if self[row, col] == 1:
          str += "*"
        else:
          str += " "
      if row != self.rows-1:
        str += "\n"

    writer.write(str)

  def __getitem__(self, row: Int, col: Int) -> Int:
    return self.data[row][col]

  def __setitem__(mut self, row: Int, col: Int, value: Int) -> None:
    self.data[row][col] = value
