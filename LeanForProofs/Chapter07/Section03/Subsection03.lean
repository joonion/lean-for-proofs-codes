/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section01.Subsection03


#check ∀ n : Nat, 2 * triangular n = n * (n + 1)


#check Nat.mul_add
#check Nat.add_mul
#check Nat.mul_comm


theorem triangularFormula (n : Nat) :
    2 * triangular n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      2 * triangular (n + 1)
          = 2 * (triangular n + (n + 1)) := by
              rw [triangular]
      _ = 2 * triangular n + 2 * (n + 1) :=
        Nat.mul_add 2 _ _
      _ = n * (n + 1) + 2 * (n + 1) := by rw [ih]
      _ = (n + 2) * (n + 1) := by rw [← Nat.add_mul]
      _ = (n + 1) * (n + 2) := Nat.mul_comm (n + 2) (n + 1)


-- 연습문제 7.3.3 · 홀수의 합
section
open Chapter07Square


theorem squareEq (n : Nat) : square n = n * n := by
  sorry


end
