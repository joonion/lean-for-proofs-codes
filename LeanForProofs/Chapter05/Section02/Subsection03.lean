/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (n : Nat) : n + 0 = n := by
  rfl


example (a b : Nat) (h : a = b) : a = b := by
  exact h


-- 연습문제 5.2.3 · 증명 문맥과 목표 읽기
example (x y : Nat) (hxy : x = y) : x + 0 = y := by
  sorry
