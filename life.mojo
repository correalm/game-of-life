from grid import Grid

def grid_str(grid: Grid) -> String:
  var str = String()

  for row in range(grid.rows):
    for col in range(grid.cols):
      if grid.data[row][col] == 1:
        str += "*"
      else:
        str += " "
    if row != grid.rows-1:
      str += "\n"

  return str
    
def main():
    var grid = Grid(8, 8, [
      [0, 1, 0, 0, 0, 0, 0, 0],
      [0, 0, 1, 0, 0, 0, 0, 0],
      [1, 1, 1, 0, 0, 0, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 0],
      [0, 0, 0, 0, 0, 0, 0, 0],
    ])

    print(grid_str(grid))
