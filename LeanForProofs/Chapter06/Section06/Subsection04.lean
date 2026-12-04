/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter06.Section06.Subsection02


example : ∃ a b : Nat, a + b = 5 := ⟨2, 3, rfl⟩


example : ∀ n : Nat, ∃ m : Nat, m = n + 1 := by
  intro n
  exact ⟨n + 1, rfl⟩


example : ∀ n : Nat, ∃ m : Nat, n = m := by
  intro n
  exact ⟨n, rfl⟩

example : ¬ (∃ m : Nat, ∀ n : Nat, n = m) := by
  intro h
  rcases h with ⟨m, hm⟩
  have h₀ : 0 = m := hm 0
  have h₁ : 1 = m := hm 1
  have heq : 0 = 1 := Eq.trans h₀ h₁.symm
  exact Nat.noConfusion heq


example (α β : Type) (R : α → β → Prop) :
    (∃ y, ∀ x, R x y) → (∀ x, ∃ y, R x y) := by
  intro h x
  rcases h with ⟨y, hy⟩
  exact ⟨y, hy x⟩


theorem existsOr (α : Type) (P Q : α → Prop) :
    (∃ x, P x ∨ Q x) ↔ (∃ x, P x) ∨ (∃ x, Q x) := by
  constructor
  · intro h
    rcases h with ⟨x, hx⟩
    cases hx with
    | inl hp => exact Or.inl ⟨x, hp⟩
    | inr hq => exact Or.inr ⟨x, hq⟩
  · intro h
    cases h with
    | inl hp =>
      rcases hp with ⟨x, hx⟩
      exact ⟨x, Or.inl hx⟩
    | inr hq =>
      rcases hq with ⟨x, hx⟩
      exact ⟨x, Or.inr hx⟩


-- 연습문제 6.6.4 · 복합 명제의 증명
example (α : Type) (P Q : α → Prop) :
    (∃ x, P x ∧ Q x) → (∃ x, P x) ∧ (∃ x, Q x) := by
  sorry
