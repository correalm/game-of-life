from grid import Grid
    
def main():
    var life = Grid.random(8, 16)

    print(String(life))
    print(String(life.evolve()))
