/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b : Nat) (h : a = b) : a + 3 = b + 3 := by
  rw [h]


example (a b : Nat) (h : a = b) : a + 3 = b + 3 := by
  rewrite [h]
  rfl


-- 연습문제 5.4.2 · 목표 재작성하기
example (p q : Nat) (h : p = q) :
    p * p + 2 = q * q + 2 := by
  sorry
