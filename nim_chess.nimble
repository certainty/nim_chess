# Package

version       = "0.1.0"
author        = "david"
description   = "A chess game"
license       = "MIT"
srcDir        = "src"
installExt    = @["nim"]
bin           = @["nim_chess"]
binDir        = "build"


# Dependencies

requires "nim >= 2.4.2"
requires "https://github.com/Paycei/naylib"
