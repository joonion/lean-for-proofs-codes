/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (P Q : Prop)

#check (P ∧ Q)  -- P ∧ Q : Prop
#check And P Q  -- P ∧ Q : Prop
#print And
end


example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q :=
  And.intro hp hq

example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q :=
  ⟨hp, hq⟩


example (P Q : Prop) (hp : P) (hq : Q) : P ∧ Q := by
  constructor
  · exact hp
  · exact hq


example (P Q : Prop) (h : P ∧ Q) : P :=
  And.left h

example (P Q : Prop) (h : P ∧ Q) : Q :=
  And.right h


example (P Q : Prop) : P ∧ Q → Q ∧ P :=
  fun h => ⟨h.right, h.left⟩

example (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro h
  constructor
  · exact h.right
  · exact h.left


example (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro h
  rcases h with ⟨hp, hq⟩
  exact ⟨hq, hp⟩


-- 연습문제 6.3.1 · 논리곱의 구성과 분해
example (P Q R : Prop) : (P ∧ Q) ∧ R → P ∧ R := by
  sorry
