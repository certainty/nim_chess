import nim_chess/chess/types
import nim_chess/chess/square

Move* = object
  source*: Square
  target*: Square
  promotion*: Option[PieceType]
