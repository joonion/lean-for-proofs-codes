/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def square (n : Nat) : Nat := n * n
private def rectangleArea (w h : Nat) : Nat := w * h


#eval square 3   -- 9
#eval square 5   -- 25
#eval square 10  -- 100


#eval rectangleArea 10 20  -- 200
#eval square 3 + square 4  -- 25
#eval square (square 2)    -- 16


#eval square 2 + 3    -- 7
#eval square (2 + 3)  -- 25
