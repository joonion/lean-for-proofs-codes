/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (n : Nat) : n + 0 = n := by
  rfl


#print Nat.add
#print equations Nat.add


#check Nat.zero_add  -- Nat.zero_add (n : Nat) : 0 + n = n

example (n : Nat) : 0 + n = n := by
  exact Nat.zero_add n
