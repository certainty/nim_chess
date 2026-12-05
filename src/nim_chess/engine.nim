import nim_chess/chess/position
import nim_chess/chess/types

import nim_chess/chess/types
import nim_chess/chess/square
import nim_chess/chess/position
import nim_chess/chess/move

type Engine* = object
    position: Position
    currentPlayer: Player
    whitePlayer: Player

func newEnging*(): Engine
    Engine(position: makeStartPosition(), currentPlayer: PlayerA, whitePlayer: PlayerA)
          
func position*(engine: Engine): Position
     engine.position
         
# proc loadPosition*(engine: var Engine, position: Position)
# func currentPlayer*(engine: Engine): Player
# proc makeMove*(engine: var Engine, move: Move)
# func isLegalMove(engine: Engine, move: Move): bool
