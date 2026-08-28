from cell import Cell

comptime Board = List[List[Cell]]


@fieldwise_init
struct Grid(Copyable, Writable):
    var rows: Int
    var cols: Int
    var data: Board

    @staticmethod
    def random(rows: Int, cols: Int) -> Self:
        var board: Board = []

        for _ in range(rows):
            var row_data: List[Cell] = []
            for _ in range(cols):
                row_data.append(Cell.random())

            # transfer the row ownership to the list
            board.append(row_data^)

        # transfer the list ownership to the new structure
        return Self(rows, cols, board^)

    def evolve(self) -> Self:
        var next_generation: Board = []

        for row in range(self.rows):
            var row_data = List[Cell]()

            # using module to go back to the initial line
            var row_above = (row - 1) % self.rows
            var row_bellow = (row + 1) % self.rows

            for col in range(self.cols):
                var col_left = (col - 1) % self.cols
                var col_right = (col + 1) % self.cols

                var neighbors = [
                    self[row_above, col],
                    self[row_bellow, col],
                    self[row, col_left],
                    self[row, col_right],
                    self[row_above, col_left],
                    self[row_above, col_right],
                    self[row_bellow, col_left],
                    self[row_bellow, col_right],
                ]

                var cell = self[row, col]
                row_data.append(cell.evolve(neighbors))

            next_generation.append(row_data^)

        return Self(self.rows, self.cols, next_generation^)

    def write_to(self, mut writer: Some[Writer]):
        for row in range(self.rows):
            for col in range(self.cols):
                writer.write(self[row, col])
            writer.write("\n")

    def __getitem__(self, row: Int, col: Int) -> Cell:
        return self.data[row][col].copy()
