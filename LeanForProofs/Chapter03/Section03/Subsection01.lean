/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def p : Nat × Nat := (3, 4)

#check p   -- p : Nat × Nat
#eval p.1  -- 3
#eval p.2  -- 4

#check ("Lean", 4)  -- ("Lean", 4) : String × Nat
#check (3, true)    -- (3, true) : Nat × Bool


structure GridPoint where
  x : Nat
  y : Nat
  deriving Repr

def point : GridPoint :=
  { x := 3, y := 4 }

#eval point.x  -- 3
#eval point.y  -- 4


def addPoints (p q : GridPoint) : GridPoint :=
  { x := p.x + q.x
    y := p.y + q.y }

#eval addPoints
  { x := 1, y := 2 }
  { x := 3, y := 4 }


def moveRight (p : GridPoint) : GridPoint :=
  { p with x := p.x + 1 }

#eval point            -- { x := 3, y := 4 }
#eval moveRight point  -- { x := 4, y := 4 }
#eval point            -- { x := 3, y := 4 }
