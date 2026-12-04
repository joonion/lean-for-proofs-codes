/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def sumOfSquaresImp (x y : Nat) : Nat := Id.run do
  let mut result := 0
  result := result + x * x
  result := result + y * y
  return result

#eval sumOfSquaresImp 3 4  -- 25


def square (x : Nat) : Nat :=
  x * x

def sumOfSquares (x y : Nat) : Nat :=
  square x + square y

#eval sumOfSquares 3 4  -- 25
