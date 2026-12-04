/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def triangularFor (n : Nat) : Nat := Id.run do
  let mut total := 0
  for i in 1...=n do
    total := total + i
  return total

#eval triangularFor 0  -- 0
#eval triangularFor 5  -- 15
