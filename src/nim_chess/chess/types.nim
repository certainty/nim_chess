
type
  Color* = enum
    White,
    Black
    
  PieceType* = enum
    King, Queen, Bishop, Knight, Rook, Pawn
    
  Piece* = object
    color*: Color
    kind*: PieceType
    
  Player* = enum
    PlayerA,
    PlayerB
    
func black*(kind: PieceType): Piece =
  Piece(color: Black, kind: kind)

func white*(kind: PieceType): Piece =
  Piece(color: White, kind: kind)
