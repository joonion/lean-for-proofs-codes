/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b c : Nat) (f : Nat → Nat)
    (h₁ : a = b) (h₂ : f a = c) : f b = c := by
  rw [h₁] at h₂
  exact h₂


example (a b c : Nat) (f : Nat → Nat)
    (h₁ : a = b) (h₂ : f a = c) : f b = c := by
  rw [← h₁]
  exact h₂


-- 연습문제 5.4.5 · 가정 재작성하기
example (a b c : Nat) (h : a = b) (k : b * 2 = c) :
    a * 2 = c := by
  sorry
