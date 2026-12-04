/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (P Q : Prop)

#check (P ↔ Q)  -- P ↔ Q : Prop
#check Iff P Q  -- P ↔ Q : Prop
#print Iff
end


example (P Q : Prop) (hpq : P → Q) (hqp : Q → P) : P ↔ Q :=
  Iff.intro hpq hqp

example (P Q : Prop) (hpq : P → Q) (hqp : Q → P) : P ↔ Q :=
  ⟨hpq, hqp⟩


example (P Q : Prop) (h : P ↔ Q) : P → Q := h.mp
example (P Q : Prop) (h : P ↔ Q) : Q → P := h.mpr


example (P Q : Prop) : P ∧ Q ↔ Q ∧ P := by
  constructor
  · intro h
    exact ⟨h.right, h.left⟩
  · intro h
    exact ⟨h.right, h.left⟩


-- 연습문제 6.3.4 · 논리적 동치의 증명
example (P Q : Prop) : P ∨ Q ↔ Q ∨ P := by
  sorry
