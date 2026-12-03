/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def p : Nat × Nat := (3, 4)

#check p
#eval p.1
#eval p.2

#check ("Lean", 4)
#check (3, true)


structure GridPoint where
  x : Nat
  y : Nat
  deriving Repr

def point : GridPoint :=
  { x := 3, y := 4 }

#eval point.x
#eval point.y


def addPoints (p q : GridPoint) : GridPoint :=
  { x := p.x + q.x
    y := p.y + q.y }

#eval addPoints
  { x := 1, y := 2 }
  { x := 3, y := 4 }


def moveRight (p : GridPoint) : GridPoint :=
  { p with x := p.x + 1 }

#eval point
#eval moveRight point
#eval point
