import nim_chess/chess/types
import nim_chess/chess/square
import std/options

type
  Position* = object
    board*: array[64, Option[Piece]]
    sideToMove*: Player

func boardIdx(square: Square): int =
  (ord(square.rank) - 1) * 8 + (ord(square.file) - ord('a'))
     
func pieceAt*(position: Position, square: Square): Option[Piece] =
  position.board[boardIdx(square)]

func setPiece*(position: var Position, square: Square, piece: Option[Piece]) =
  position.board[boardIdx(square)] = piece

func isEmpty*(position: Position, square: Square): bool =
  position.pieceAt(square).isNone
  
iterator pieces*(position: Position): tuple[square: Square, piece: Piece] =
  for square in squares():
    let piece = position.pieceAt(square)
    if piece.isSome:
      yield(square, piece.get)

  
func makeStartPosition*(): Position =
     result.sideToMove = PlayerA

     result.setPiece(square('a', 1), some(white(Rook)))
     result.setPiece(square('b', 1), some(white(Knight)))
     result.setPiece(square('c', 1), some(white(Bishop)))
     result.setPiece(square('d', 1), some(white(Queen)))
     result.setPiece(square('e', 1), some(white(King)))
     result.setPiece(square('f', 1), some(white(Bishop)))
     result.setPiece(square('g', 1), some(white(Knight)))
     result.setPiece(square('h', 1), some(white(Rook)))

     for file in files():
       result.setPiece(square(file, 2), some(white(Pawn)))

     result.setPiece(square('a', 8), some(black(Rook)))
     result.setPiece(square('b', 8), some(black(Knight)))
     result.setPiece(square('c', 8), some(black(Bishop)))
     result.setPiece(square('d', 8), some(black(Queen)))
     result.setPiece(square('e', 8), some(black(King)))
     result.setPiece(square('f', 8), some(black(Bishop)))
     result.setPiece(square('g', 8), some(black(Knight)))
     result.setPiece(square('h', 8), some(black(Rook)))
     
     for file in files():
       result.setPiece(square(file, 7), some(black(Pawn)))

    

     
