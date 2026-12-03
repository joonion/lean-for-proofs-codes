/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def square (n : Nat) : Nat := n * n
private def rectangleArea (w h : Nat) : Nat := w * h


#eval square 3
#eval square 5
#eval square 10


#eval rectangleArea 10 20
#eval square 3 + square 4
#eval square (square 2)


#eval square 2 + 3
#eval square (2 + 3)
