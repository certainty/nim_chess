import std/options
import nim_chess/chess/types
import nim_chess/chess/square

type Move* = object
  source*: Square
  target*: Square
  promotion*: Option[PieceType]
