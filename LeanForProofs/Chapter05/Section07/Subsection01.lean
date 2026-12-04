/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (n : Nat) : 0 + (n + 0) = n := by
  rw [Nat.zero_add, Nat.add_zero]

example (n : Nat) : 0 + (n + 0) = n := by
  simp
