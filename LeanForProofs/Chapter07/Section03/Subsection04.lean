/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section03.Subsection03


theorem triangularStep (n : Nat) :
    n * (n + 1) + 2 * (n + 1) = (n + 1) * (n + 2) := by
  calc
    n * (n + 1) + 2 * (n + 1)
        = (n + 2) * (n + 1) := by rw [← Nat.add_mul]
    _ = (n + 1) * (n + 2) := Nat.mul_comm (n + 2) (n + 1)


theorem triangularFormula' (n : Nat) :
    2 * triangular n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [triangular, Nat.mul_add, ih]
    exact triangularStep n


-- 연습문제 7.3.4 · 짝수의 합
def evenSum : Nat → Nat
  | 0 => 0
  | n + 1 => evenSum n + 2 * (n + 1)


theorem evenSumTriangular (n : Nat) :
    evenSum n = 2 * triangular n := by
  sorry

theorem evenSumFormula (n : Nat) :
    evenSum n = n * (n + 1) := by
  sorry
