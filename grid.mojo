comptime board = List[List[Int]]

@fieldwise_init
struct Grid(Copyable, Writable):
  var rows: Int
  var cols: Int
  var data: board

  def write_to(self, mut writer: Some[Writer]):
    var str = String()

    for row in range(self.rows):
      for col in range(self.cols):
        if self.data[row][col] == 1:
          str += "*"
        else:
          str += " "
      if row != self.rows-1:
        str += "\n"

    writer.write(str)
