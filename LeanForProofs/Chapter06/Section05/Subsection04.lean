/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example : ∀ a b : Nat, a + b = b + a := by
  intro a b
  exact Nat.add_comm a b


theorem addZeroA (n : Nat) : n + 0 = n := rfl

theorem addZeroB : ∀ n : Nat, n + 0 = n :=
  fun n => Eq.refl n

#check addZeroA    -- addZeroA (n : Nat) : n + 0 = n
#check addZeroB    -- addZeroB (n : Nat) : n + 0 = n
#check addZeroA 5  -- addZeroA 5 : 5 + 0 = 5
#check addZeroB 5  -- addZeroB 5 : 5 + 0 = 5


example : ∀ a b c : Nat, a = b → a + c = b + c := by
  intro a b c h
  rw [h]


example : ∀ a b c : Nat, a = b → b = c → a = c := by
  intro a b c hab hbc
  exact Eq.trans hab hbc


theorem forallAnd (α : Type) (P Q : α → Prop) :
    (∀ x, P x ∧ Q x) ↔ (∀ x, P x) ∧ (∀ x, Q x) := by
  constructor
  · intro h
    constructor
    · intro x
      exact (h x).left
    · intro x
      exact (h x).right
  · intro h x
    exact ⟨h.left x, h.right x⟩


example (α : Type) (P Q : α → Prop) :
    (∀ x, P x ∧ Q x) ↔ (∀ x, P x) ∧ (∀ x, Q x) :=
  ⟨fun h => ⟨fun x => (h x).left, fun x => (h x).right⟩,
   fun h x => ⟨h.left x, h.right x⟩⟩


example : ∀ n : Nat, 0 + n = n := by
  intro n
  exact Nat.zero_add n


-- 연습문제 6.5.3 · 일반적인 성질의 증명
example (α : Type) (P Q : α → Prop) :
    (∀ x, P x → Q x) →
    (∀ x, ¬ Q x) →
    (∀ x, ¬ P x) := by
  sorry
