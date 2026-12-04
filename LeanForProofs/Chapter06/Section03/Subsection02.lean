/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (P Q : Prop)

#check (P ∨ Q)  -- P ∨ Q : Prop
#check Or P Q   -- P ∨ Q : Prop
#print Or
end


example (P Q : Prop) (hp : P) : P ∨ Q := Or.inl hp
example (P Q : Prop) (hq : Q) : P ∨ Q := Or.inr hq

example (P Q : Prop) (hp : P) : P ∨ Q := by
  left
  exact hp

example (P Q : Prop) (hq : Q) : P ∨ Q := by
  right
  exact hq


example (P Q R : Prop) (h : P ∨ Q)
    (hpr : P → R) (hqr : Q → R) : R :=
  Or.elim h hpr hqr

example (P Q R : Prop) (h : P ∨ Q)
    (hpr : P → R) (hqr : Q → R) : R := by
  cases h with
  | inl hp => exact hpr hp
  | inr hq => exact hqr hq


example (P Q : Prop) : P ∨ Q → Q ∨ P :=
  fun h =>
    Or.elim h (fun hp => Or.inr hp) (fun hq => Or.inl hq)

example (P Q : Prop) : P ∨ Q → Q ∨ P := by
  intro h
  cases h with
  | inl hp =>
    right
    exact hp
  | inr hq =>
    left
    exact hq


example (P Q : Prop) : P ∨ Q → Q ∨ P := by
  intro h
  rcases h with hp | hq
  · exact Or.inr hp
  · exact Or.inl hq


-- 연습문제 6.3.2 · 논리합의 도입
example (P Q R : Prop) : Q → P ∨ (Q ∨ R) := by
  sorry


-- 연습문제 6.3.3 · 경우 분석
example (P Q R : Prop) (h : P ∨ Q)
    (hp : P → R) (hq : Q → R) : R ∨ P := by
  sorry
