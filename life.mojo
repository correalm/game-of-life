comptime board = List[List[Int]]

def board_str(num_rows: Int, num_cols: Int, board: board) -> String:
  var str = String()

  for row in range(num_rows):
    for col in range(num_cols):
      if board[row][col] == 1:
        str += "*"
      else:
        str += " "
    if row != num_rows-1:
      str += "\n"

  return str
    
def main():
    var num_rows = 8
    var num_cols = 8
    var board: board = [
        [0, 1, 0, 0, 0, 0, 0, 0],
        [0, 0, 1, 0, 0, 0, 0, 0],
        [1, 1, 1, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0, 0, 0],
    ]

    print(board_str(num_rows, num_cols, board))
