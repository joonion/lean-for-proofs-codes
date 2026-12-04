/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [Nat.add_succ, ih]


example (n : Nat) : 0 + n = n := by
  simp


example (a b : Nat) : a + b = b + a := by
  simp only [Nat.add_comm]

example (a b : Nat) : a + b = b + a :=
  Nat.add_comm a b


example (n : Nat) : n + 0 = n := rfl


-- 연습문제 5.7.6 · 귀납적 증명을 단순화하기
example (n : Nat) : 0 * n = 0 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      0 * Nat.succ k = 0 * k + 0 := rfl
      _ = 0 + 0 := by rw [ih]
      _ = 0 := rfl
