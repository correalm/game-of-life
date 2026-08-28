from std import random


@fieldwise_init
struct Cell(Copyable, Writable):
    var alive: Bool

    @staticmethod
    def random() -> Self:
        random.seed()
        return Cell(Bool(random.random_si64(0, 1)))

    def write_to(self, mut writer: Some[Writer]):
        writer.write("*" if self.alive else " ")

    # maps the state of the cell in the next generation
    # with that we encapsulate the logic for live or dye
    def evolve(self, neighbors: Array[Cell, 8]) -> Self:
        var num_neighbors = 0
        for neighbor in neighbors:
            if neighbor.alive:
                num_neighbors += 1

        var next_gen_alive = False

        if self.alive and (num_neighbors == 2 or num_neighbors == 3):
            next_gen_alive = True
        elif not self.alive and num_neighbors == 3:
            next_gen_alive = True

        return Cell(next_gen_alive)
