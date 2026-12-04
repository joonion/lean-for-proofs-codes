/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (P : Prop) : P ∧ ¬ P → False := by
  intro h
  exact h.right h.left


example (Q : Prop) (h : False) : Q := False.elim h

example (P Q : Prop) (hp : P) (hnp : ¬ P) : Q :=
  False.elim (hnp hp)


example (P Q : Prop) (hp : P) (hnp : ¬ P) : Q :=
  absurd hp hnp


example (P Q : Prop) (hp : P) (hnp : ¬ P) : Q := by
  exfalso
  exact hnp hp


example (P Q : Prop) (hp : P) (hnp : ¬ P) : Q := by
  contradiction


-- 연습문제 6.4.3 · 모순을 이용한 추론
example (P Q R : Prop) (hp : P)
    (hpq : P → Q) (hnq : ¬ Q) : R := by
  sorry
