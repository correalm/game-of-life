from grid import Grid
    
def main() raises:
    var life = Grid.random(8, 16)

    print("Starting a new game\n")

    while True:
      print(String(life))
      var command = input("type 'q' to quit and 'e' to evolve: ")

      if command == 'e':
        life = life.evolve()
      elif command == 'q':
        break
