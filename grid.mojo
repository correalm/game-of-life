comptime board = List[List[Int]]

@fieldwise_init
struct Grid(Copyable):
  var rows: Int
  var cols: Int
  var data: board
