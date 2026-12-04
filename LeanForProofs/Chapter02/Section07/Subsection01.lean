/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def sumOfSquaresDo (a b : Nat) : Nat := Id.run do
  let x := a * a
  let y := b * b
  return x + y

#eval sumOfSquaresDo 3 4  -- 25


#check (sumOfSquaresDo : Nat → Nat → Nat)
