/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b c : Nat) : a = b → a + c = b + c := by
  intro h
  rw [h]


example (P Q R : Prop) (hpq : P → Q) (hqr : Q → R) :
    P → R := by
  intro hp
  exact hqr (hpq hp)


example (P Q R : Prop) (hpq : P → Q) (hqr : Q → R) :
    P → R := by
  intro hp
  apply hqr
  apply hpq
  exact hp


-- 연습문제 6.2.3 · 직접 증명
example (a b c : Nat) : a = b → c * a = c * b := by
  sorry
