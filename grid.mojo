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

  def evolve(self) -> Self:
    var next_generation: board = []

    for row in range(self.rows):
      var row_data = List[Int]()

      # using module to go back to the initial line
      var row_above = (row - 1) % self.rows
      var row_bellow = (row + 1) % self.rows

      for col in range(self.cols):
        var col_left = (col - 1) % self.cols
        var col_right = (col + 1) % self.cols

        var num_neighbors = (
          self[row_above, col]
          + self[row_bellow, col]
          + self[row, col_left]
          + self[row, col_right]
          + self[row_above, col_left]
          + self[row_above, col_right]
          + self[row_bellow, col_left]
          + self[row_bellow, col_right]
        )

        var new_state = 0

        if self[row, col] == 1 and (num_neighbors == 2 or num_neighbors == 3):
          new_state = 1
        elif self[row, col] == 0 and num_neighbors == 3:
          new_state = 1

        row_data.append(new_state)

      next_generation.append(row_data^)

    return Self(self.rows, self.cols, next_generation^)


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
