/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b : Nat) : (0 + a) * (b + 0) = a * b := by
  simp


example (a b : Nat) (h : 0 + a = b) : a = b := by
  simp at h
  exact h


-- 연습문제 5.7.1 · 재작성 증명을 단순화 증명으로 변환하기
example (a b : Nat) : a * 1 + b * 0 = a := by
  rw [Nat.mul_one, Nat.mul_zero, Nat.add_zero]


-- 연습문제 5.7.2 · 가정과 목표를 단순화하기
example (a b : Nat) (h : a * 1 + 0 = 0 + b) :
    a * 1 = b + 0 := by
  sorry
