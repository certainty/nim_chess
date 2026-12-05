import raylib
import std/math as math
import std/strformat
import std/tables
import nim_chess/chess/types
import nim_chess/chess/square
import nim_chess/chess/position


const ranks = ["a", "b", "c", "d", "e", "f", "g", "h"]
const spriteDimensions = 45


type
  PieceSprite = object
    source: Rectangle
    scale: float32
  PieceSprites = Table[Piece, PieceSprite]
  
  GameState = object
    squareSize: int32

proc newGameState*(): GameState =
  result.squareSize = 60

proc spriteRect(file, rank : int): Rectangle =
  Rectangle(
    x: float32(file * spriteDimensions),
    y: float32(rank * spriteDimensions),
    width: float32(spriteDimensions),
    height: float32(spriteDimensions)
  )

proc initPieceSprites(): PieceSprites =
  let scale = 0.99
  result[white(King)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[white(Queen)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[white(Bishop)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[white(Knight)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[white(Pawn)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[white(Rook)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[black(King)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[black(Queen)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[black(Bishop)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[black(Knight)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[black(Rook)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )
  result[black(Pawn)] = PieceSprite(
    source: spriteRect(0, 0), scale: scale
  )

proc drawPiece(texture: Texture2D, sprites: PieceSprites, piece: Piece, x, y, squareSize: float32, pieceSize: float32) =
  let
    sprite = sprites[piece]

  let dest = Rectangle(
    x: x + (squareSize - pieceSize) / 2,
    y: y + (squareSize - pieceSize) / 2,
    width: pieceSize,
    height: pieceSize
  )

  drawTexture(
    texture,
    sprite.source,
    dest,
    Vector2(x: 0, y: 0),
    0,
    White
  )
  
proc drawBorders(squareSize, borderWidth, dim : int32, color: raylib.Color = Brown) =
  let
    offset : int32 = int32(floor(cast[float32](squareSize) / 2.0) + 20)
    fontSize : int32 = 20
  
  for num in countup(0, 7):
    let  
      rank = fmt"{8 - num}"
      file = ranks[num]
    drawText(rank, 10, cast[int32](num * squareSize + offset + borderWidth + fontSize), fontSize, Black)
    drawText(file, cast[int32](num * squareSize + offset + borderWidth + fontSize), dim - fontSize - 10, fontSize, Black)

func flipColor(color, black, white: raylib.Color): raylib.Color =
  if color == white:
    black
  else:
    white
     
proc drawSquares(squareSize, borderSize, dim : int32, white: raylib.Color = White, black : raylib.Color = Black) =
  var color = white
  
  for file in 0..7:
    for rank in 0..7:
      drawRectangle(cast[int32](borderSize + file * squareSize), cast[int32](borderSize + rank * squareSize), squareSize, squareSize, color)
      color = flipColor(color, white, black)
    color = flipColor(color, white, black)

# returns top-left corner position of the square
func squareToPos(gameState: GameState, square: Square): tuple[x: int32, y: int32] =
  return (x : int32(ord(square.file) * gameState.squareSize), y: int32(ord(square.rank) * gameState.squareSize))

proc runGameLoop*(state: var GameState, borderSize : int32 = 30) =
  let dim : int32 = state.squareSize * 8 + 2 * borderSize
  
  initWindow(dim, dim, "chess")
  defer: closeWindow()

  let piecesTexture = loadTexture("assets/pieces-sprite.png")
  let sprites = initPieceSprites()
  
  setTargetFPS(60)
  
  while not windowShouldClose():
    drawing:
      clearBackground(LightGray)
      drawBorders(state.squareSize, borderSize, dim)      
      drawSquares(state.squareSize, borderSize, dim, raylib.Color(r: 228, g: 223, b: 170, a: 255), raylib.Color(r: 110, g: 127, b: 92, a: 255))
      drawPiece(piecesTexture, sprites, white(King), float32(100), float32(100), float32(45), float32(45))
