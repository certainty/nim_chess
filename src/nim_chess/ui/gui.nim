import raylib
import std/math as math
import std/strformat

const ranks = ["a", "b", "c", "d", "e", "f", "g", "h"]

proc drawBorders(fieldSize, borderWidth, dim : int32, color: Color = Brown) =
  let
    offset : int32 = cast[int32](floor(cast[float32](fieldSize) / 2.0) + 20)
    fontSize : int32 = 20
  
  for num in countup(0, 7):
    let  
      rank = fmt"{8 - num}"
      file = ranks[num]
    drawText(rank, 10, cast[int32](num * fieldSize + offset + borderWidth + fontSize), fontSize, Black)
    drawText(file, cast[int32](num * fieldSize + offset + borderWidth + fontSize), dim - fontSize - 10, fontSize, Black)

func flipColor(color, black, white: Color): Color =
  if color == white:
    black
  else:
    white
     
proc drawFields(fieldSize, borderSize, dim : int32, white: Color = White, black : Color = Black) =
  var color = white
  
  for file in 0..7:
    for rank in 0..7:
      drawRectangle(cast[int32](borderSize + file * fieldSize), cast[int32](borderSize + rank * fieldSize), fieldSize, fieldSize, color)
      color = flipColor(color, white, black)
    color = flipColor(color, white, black)
      
proc RunBoard*(fieldSize : int32 = 60, borderSize : int32 = 30) =
  let dim : int32 = fieldSize * 8 + 2 * borderSize
  
  initWindow(dim, dim, "chess")
  setTargetFPS(60)
  
  while not windowShouldClose():
    drawing:
      clearBackground(LightGray)
      drawBorders(fieldSize, borderSize, dim)      
      drawFields(fieldSize, borderSize, dim,Color(r: 228, g: 223, b: 170, a: 255), Color(r: 110, g: 127, b: 92, a: 255))
      
  closeWindow()



