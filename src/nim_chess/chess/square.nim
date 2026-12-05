type
  File* = range['a'..'h']
  
  Rank* = range[1..8]
  
  Square* = object
    file*: File
    rank*: Rank

func square*(file: char, rank: int): Square =
  Square(file: File(file), rank: Rank(rank))
    
iterator files*(): File =
  for f in ord('a')..ord('h'):
    yield File(f)

iterator ranks*(): Rank =
  for r in 1..8:
    yield Rank(r)

iterator squares*(): Square =
  for r in ranks():
    for f in files():
      yield Square(file: f, rank: r)

