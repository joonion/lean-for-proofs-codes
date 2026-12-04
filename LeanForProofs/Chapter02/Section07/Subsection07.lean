/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def triangularRec : Nat → Nat
  | 0 => 0
  | n + 1 => triangularRec n + (n + 1)

private def triangularWhile (n : Nat) : Nat := Id.run do
  let mut i := 1
  let mut total := 0
  while i ≤ n do
    total := total + i
    i := i + 1
  return total

private def triangularFor (n : Nat) : Nat := Id.run do
  let mut total := 0
  for i in 1...=n do
    total := total + i
  return total


#check (triangularRec : Nat → Nat)
#check (triangularWhile : Nat → Nat)
#check (triangularFor : Nat → Nat)

#eval triangularRec 5    -- 15
#eval triangularWhile 5  -- 15
#eval triangularFor 5    -- 15
