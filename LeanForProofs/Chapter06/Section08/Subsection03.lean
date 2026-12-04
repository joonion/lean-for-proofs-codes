/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example : 3 < 5 := by
  have h : decide (3 < 5) = true := rfl
  exact of_decide_eq_true h

example : 3 < 5 := of_decide_eq_true rfl

example : ¬ (5 < 3) := of_decide_eq_false rfl


#check @of_decide_eq_true
#check @of_decide_eq_false
#check @decide_eq_true
#check @decide_eq_false

example (P : Prop) [Decidable P] (h : P) :
    decide P = true :=
  decide_eq_true h


theorem decideCorrect (P : Prop) [Decidable P] :
    decide P = true ↔ P :=
  ⟨of_decide_eq_true, decide_eq_true⟩


example : 3 < 5 := by decide
example : 2 + 3 = 5 := by decide
example : 2 + 3 ≠ 6 := by decide
example : 3 < 5 ∧ 7 ≠ 9 := by decide


example : ¬ (5 < 3) := by decide


example (P : Prop) : P ∨ ¬ P := Classical.em P

example : ∀ P : Prop, P ∨ ¬ P := fun P => Classical.em P


-- 연습문제 6.8.2 · 계산을 이용한 증명
example : 3 * 4 = 12 := by
  sorry

example : 3 * 4 ≠ 13 := by
  sorry

example : 2 < 5 ∧ 7 ≠ 9 := by
  sorry

example (P Q : Prop) [Decidable P] [Decidable Q] :
    decide (P ∧ Q) = true ↔ P ∧ Q := by
  sorry
