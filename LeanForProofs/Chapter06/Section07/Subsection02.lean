/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Classical.em  -- Classical.em (p : Prop) : p ∨ ¬p

example (P : Prop) : P ∨ ¬ P := Classical.em P


example (P Q : Prop)
    (hpq : P → Q) (hnpq : ¬ P → Q) : Q := by
  cases Classical.em P with
  | inl hp => exact hpq hp
  | inr hnp => exact hnpq hnp


example (P Q : Prop)
    (hpq : P → Q) (hnpq : ¬ P → Q) : Q := by
  classical
  by_cases hp : P
  · exact hpq hp
  · exact hnpq hp


theorem zeroOrNonzero (n : Nat) : n = 0 ∨ n ≠ 0 := by
  by_cases h : n = 0
  · exact Or.inl h
  · exact Or.inr h

#print axioms zeroOrNonzero


-- 연습문제 6.7.2 · 배중률의 활용
example (P Q : Prop) : (P → Q) → ¬ P ∨ Q := by
  sorry
