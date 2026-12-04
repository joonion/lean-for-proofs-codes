/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def maxOfTwo (a b : Nat) : Nat :=
  if a ≥ b then
    a
  else
    b

#eval maxOfTwo
  3 5
