/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b : Nat) (h : a = b) : a + 1 = b + 1 := by
  rw [h]

example (a b : Nat) (h : a = b) : a + 1 = b + 1 := by
  rw [← h]


example (a b c : Nat) (f : Nat → Nat)
    (h₁ : a = b) (h₂ : f b = c) : f a = c := by
  rw [h₁]
  rw [h₂]


example (a b c : Nat) (f : Nat → Nat)
    (h₁ : a = b) (h₂ : f b = c) : f a = c := by
  rw [h₁, h₂]


-- 연습문제 5.4.3 · 재작성 방향 선택하기
example (a b c : Nat) (h : a = b) (k : a + 2 = c) :
    b + 2 = c := by
  sorry


-- 연습문제 5.4.4 · 재작성 순서 결정하기
example (w x y z : Nat) (f g : Nat → Nat)
    (h₁ : x = y) (h₂ : f y = z) (h₃ : g z = w) :
    g (f x) = w := by
  sorry
