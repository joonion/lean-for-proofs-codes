/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def square (n : Nat) : Nat := n * n
private def increment (n : Nat) : Nat := n + 1


def compose {α β γ : Type} (f : β → γ) (g : α → β) :
    α → γ :=
  fun x => f (g x)

#eval compose square increment 3  -- 16
#eval compose increment square 3  -- 10


#eval (square ∘ increment) 3  -- 16
#eval (increment ∘ square) 3  -- 10


def isOdd (n : Nat) : Bool :=
  n % 2 == 1

def sumOddSquares (xs : List Nat) : Nat :=
  let odds := List.filter isOdd xs
  let squares := List.map square odds
  List.foldr (· + ·) 0 squares

def sumOddSquares' : List Nat → Nat :=
  List.foldr (· + ·) 0 ∘
    List.map square ∘ List.filter isOdd

#eval sumOddSquares [1, 2, 3, 4, 5]   -- 35
#eval sumOddSquares' [1, 2, 3, 4, 5]  -- 35
