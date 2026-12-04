/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def triangularRec : Nat → Nat
  | 0 => 0
  | n + 1 => triangularRec n + (n + 1)

def triangularLoop (n : Nat) : Nat := Id.run do
  let mut total := 0
  for i in 1...=n do
    total := total + i
  return total

#eval triangularRec 5   -- 15
#eval triangularLoop 5  -- 15
