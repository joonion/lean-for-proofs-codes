/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

theorem contraposition (P Q : Prop) :
    (P → Q) → (¬ Q → ¬ P) :=
  fun hpq hnq hp => hnq (hpq hp)

example (P Q : Prop) : (P → Q) → (¬ Q → ¬ P) := by
  intro hpq hnq hp
  have hq : Q := hpq hp
  exact hnq hq


example (a b c : Nat) : a + c ≠ b + c → a ≠ b := by
  intro hne heq
  have h : a + c = b + c := by
    rw [heq]
  exact hne h


example (P Q : Prop) (h : ¬ Q → ¬ P) (hp : P) :
    ¬ ¬ Q :=
  fun hnq => h hnq hp


-- 연습문제 6.4.4 · 대우의 활용
example (P Q R : Prop) (hpq : P → Q)
    (hqr : Q → R) : ¬ R → ¬ P := by
  sorry
