import nim_chess/chess/types
import nim_chess/ui/gui

proc main() =
  var state = newGameState()
  runGameLoop(state)
  
when isMainModule:
  main()
