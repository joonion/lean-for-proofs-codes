/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check and_assoc
#check or_assoc


theorem andOrDistribForward (P Q R : Prop) :
    P ∧ (Q ∨ R) → (P ∧ Q) ∨ (P ∧ R) := by
  intro h
  rcases h with ⟨hp, hqr⟩
  cases hqr with
  | inl hq =>
    left
    exact ⟨hp, hq⟩
  | inr hr =>
    right
    exact ⟨hp, hr⟩


theorem andOrDistrib (P Q R : Prop) :
    P ∧ (Q ∨ R) ↔ (P ∧ Q) ∨ (P ∧ R) := by
  constructor
  · exact andOrDistribForward P Q R
  · intro h
    cases h with
    | inl hpq => exact ⟨hpq.left, Or.inl hpq.right⟩
    | inr hpr => exact ⟨hpr.left, Or.inr hpr.right⟩


-- 연습문제 6.3.5 · 논리곱의 결합법칙
example (P Q R : Prop) : (P ∧ Q) ∧ R ↔ P ∧ (Q ∧ R) := by
  sorry


-- 연습문제 6.3.6 · 논리합의 분배법칙
example (P Q R : Prop) :
    P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R) := by
  sorry
