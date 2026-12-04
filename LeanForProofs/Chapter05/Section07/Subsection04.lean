/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b : Nat) (h : 0 + a = b) : a = b := by
  simpa using h


example (a b : Nat) (h : 0 + a = b) : a + 0 = b := by
  simpa only [Nat.zero_add, Nat.add_zero] using h


-- 연습문제 5.7.4 · 기존 증명 항을 이용하여 목표 해결하기
example (a b : Nat) (h : 1 * a = b) : a = 0 + b := by
  sorry
