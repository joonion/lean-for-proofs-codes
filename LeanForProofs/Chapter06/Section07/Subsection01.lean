/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (P Q : Prop) (hp : P) : P ∨ Q := Or.inl hp


-- 연습문제 6.7.1 · 구성적 증명
theorem notAndNeg (P : Prop) : ¬ (P ∧ ¬ P) := by
  sorry

#print axioms notAndNeg
