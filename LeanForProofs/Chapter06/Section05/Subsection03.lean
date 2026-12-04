/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example : ∀ n : Nat, n = n :=
  fun n => Eq.refl n

example : ∀ n : Nat, n = n := by
  intro n
  rfl


example (P : Nat → Prop) (h : ∀ n : Nat, P n) : P 3 := h 3

example (P : Nat → Prop) (h : ∀ n : Nat, P n) : P 3 := by
  apply h


example (P : Nat → Prop) (h : ∀ n : Nat, P n) :
    P 3 ∧ P 5 := by
  have h₃ : P 3 := h 3
  have h₅ : P 5 := h 5
  exact ⟨h₃, h₅⟩


example (P : Nat → Prop) (h : ∀ n : Nat, P n) : P 3 := by
  specialize h 3
  exact h


-- 연습문제 6.5.2 · 전칭 명제의 도입과 제거
example (P Q : Nat → Prop) (hp : ∀ n, P n)
    (hpq : ∀ n, P n → Q n) : ∀ n, Q n := by
  sorry
