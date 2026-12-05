import raylib
import std/math as math
import std/strformat
import std/tables
import nim_chess/chess/types
import nim_chess/chess/square
import nim_chess/chess/position
import nim_chess/engine

const ranks = ["a", "b", "c", "d", "e", "f", "g", "h"]
const spriteDimensions = 45

type
  PieceSprite = object
    source: Rectangle
    scale: float32
  PieceSprites = Table[Piece, PieceSprite]
  
  GameState = object
    squareSize: int32
    borderSize: int32
    dimensions: int32
    pieceSpriteDimensions: int32
    piecesSprites: PieceSprites
    piecesTexture: Texture2D
    # for now the engine is part of the state
    engine: Engine


proc spriteRect(file, rank : int): Rectangle =
  Rectangle(
    x: float32(file * spriteDimensions),
    y: float32(rank * spriteDimensions),
    width: float32(spriteDimensions),
    height: float32(spriteDimensions)
  )

proc initPieceSprites(): PieceSprites =
  result = initTable[Piece, PieceSprite]()
  let scale = 0.99'f32
  let pieceTypes = [King, Queen, Bishop, Knight, Rook, Pawn]
  
  for i, pieceType in pieceTypes:
    result[white(pieceType)] = PieceSprite(
      source: spriteRect(i, 0),
      scale: scale
    )

    result[black(pieceType)] = PieceSprite(
      source: spriteRect(i, 1),
      scale: scale
    )

proc newGameState*(): GameState =
  result.borderSize = 30
  result.squareSize = 60
  result.dimensions = 60 * 8 + 2 * 30
  result.engine = newEngine()

proc loadSprites(state: var GameState) =
  state.piecesTexture = loadTexture("assets/pieces-sprite.png")
  state.piecesSprites = initPieceSprites()

# returns top-left corner position of the square
func squareToPos(gameState: GameState, square: Square): tuple[x: int32, y: int32] =
    (
      x: int32(ord(square.file) - ord('a')) * gameState.squareSize + 37, # TODO: don't hardcode the offset at the end
      y: int32(8 - int(square.rank)) * gameState.squareSize + 37
    )

proc drawPiece(state: GameState, piece: Piece, x, y: int32, pieceSize: float32) =
  let
    sprite = state.piecesSprites[piece]

  let dest = Rectangle(
    x: float32(x),
    y: float32(y),
    width: pieceSize,
    height: pieceSize
  )

  drawTexture(
    state.piecesTexture,
    sprite.source,
    dest,
    Vector2(x: 0, y: 0),
    0,
    White
  )

proc drawPieces(state: GameState) =
  for i in pieces(state.engine.position):
    let squarePos = squareToPos(state, i.square)
    drawPiece(state, i.piece, squarePos.x, squarePos.y, float32(45))
  
proc drawBorders(state: GameState, color: raylib.Color = Brown) =
  let
    offset : int32 = int32(floor(cast[float32](state.squareSize) / 2.0) + 20)
    fontSize : int32 = 20
  
  for num in countup(0, 7):
    let  
      rank = fmt"{8 - num}"
      file = ranks[num]
    drawText(rank, 10, cast[int32](num * state.squareSize + offset + state.borderSize + fontSize), fontSize, Black)
    drawText(file, cast[int32](num * state.squareSize + offset + state.borderSize + fontSize), state.dimensions - fontSize - 10, fontSize, Black)

func flipColor(color, black, white: raylib.Color): raylib.Color =
  if color == white:
    black
  else:
    white
     
proc drawSquares(state: GameState, white: raylib.Color = White, black : raylib.Color = Black) =
  var color = white  
  for file in 0..7:
    for rank in 0..7:
      drawRectangle(cast[int32](state.borderSize + file * state.squareSize), cast[int32](state.borderSize + rank * state.squareSize), state.squareSize, state.squareSize, color)
      color = flipColor(color, white, black)
    color = flipColor(color, white, black)

proc runGameLoop*(borderSize : int32 = 30) =
  var state = newGameState()

  initWindow(state.dimensions, state.dimensions, "chess")
  defer: closeWindow()
  state.loadSprites()
  setTargetFPS(60)
  
  while not windowShouldClose():
    drawing:
      clearBackground(LightGray)
      drawBorders(state)
      drawSquares(state, raylib.Color(r: 228, g: 223, b: 170, a: 255), raylib.Color(r: 110, g: 127, b: 92, a: 255))
      drawPieces(state)
