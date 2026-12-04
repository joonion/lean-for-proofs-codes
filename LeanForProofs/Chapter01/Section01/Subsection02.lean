/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace Chapter01Intro


def triangular : Nat → Nat
  | 0 => 0
  | n + 1 => triangular n + (n + 1)


theorem triangular_formula (n : Nat) :
    2 * triangular n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [triangular, Nat.mul_add, ih, ← Nat.add_mul]
    exact Nat.mul_comm (n + 2) (n + 1)


end Chapter01Intro
