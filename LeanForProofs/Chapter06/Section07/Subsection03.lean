/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

theorem doubleNegIntro (P : Prop) : P → ¬ ¬ P :=
  fun hp hnp => hnp hp

example (P : Prop) : P → ¬ ¬ P := by
  intro hp hnp
  exact hnp hp


theorem doubleNegElim (P : Prop) : ¬ ¬ P → P := by
  intro h
  cases Classical.em P with
  | inl hp => exact hp
  | inr hnp => exact False.elim (h hnp)


example (P Q : Prop) : ¬ (P ∨ Q) → ¬ P ∧ ¬ Q := by
  intro h
  constructor
  · intro hp
    exact h (Or.inl hp)
  · intro hq
    exact h (Or.inr hq)


example (P Q : Prop) : ¬ (P ∧ Q) → ¬ P ∨ ¬ Q := by
  intro h
  classical
  by_cases hp : P
  · right
    intro hq
    exact h ⟨hp, hq⟩
  · left
    exact hp


-- 연습문제 6.7.3 · 드모르간 법칙
theorem deMorganOr (P Q : Prop) :
    ¬ (P ∨ Q) ↔ ¬ P ∧ ¬ Q := by
  sorry

theorem deMorganAnd (P Q : Prop) :
    ¬ (P ∧ Q) ↔ ¬ P ∨ ¬ Q := by
  sorry

#print axioms deMorganOr
#print axioms deMorganAnd
