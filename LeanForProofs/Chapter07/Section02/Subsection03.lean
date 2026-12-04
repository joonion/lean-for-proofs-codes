/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section02.Subsection01


theorem addAssoc (m n k : Nat) :
    (m + n) + k = m + (n + k) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Nat.add_succ, ih]


theorem succAdd (m n : Nat) :
    m.succ + n = (m + n).succ := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Nat.add_succ, ih]


theorem addComm (m n : Nat) : m + n = n + m := by
  induction n with
  | zero => rw [Nat.add_zero, zeroAdd]
  | succ n ih => rw [Nat.add_succ, succAdd, ih]


-- 연습문제 7.2.3 · 0과 자연수의 곱
theorem zeroMul (n : Nat) : 0 * n = 0 := by
  sorry


-- 연습문제 7.2.4 · 1과 자연수의 곱
theorem oneMul (n : Nat) : 1 * n = n := by
  sorry


-- 연습문제 7.2.5 · 곱셈의 분배법칙
theorem mulAdd (m n k : Nat) :
    m * (n + k) = m * n + m * k := by
  sorry
