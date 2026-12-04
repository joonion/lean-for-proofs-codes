/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def triangularWhile (n : Nat) : Nat := Id.run do
  let mut i := 1
  let mut total := 0
  while i ≤ n do
    total := total + i
    i := i + 1
  return total

#eval triangularWhile 0  -- 0
#eval triangularWhile 3  -- 6
#eval triangularWhile 5  -- 15
