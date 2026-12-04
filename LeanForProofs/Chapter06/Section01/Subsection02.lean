/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (P : Prop) (h : P) : P := by
  exact h


example (a b c : Nat) (h₁ : a = b) (h₂ : b = c) :
    a = c := by
  exact Eq.trans h₁ h₂


-- 연습문제 6.1.2 · 가정과 목표 파악하기
example (P Q : Prop) (hp : P) (hq : Q) : Q := by
  sorry
