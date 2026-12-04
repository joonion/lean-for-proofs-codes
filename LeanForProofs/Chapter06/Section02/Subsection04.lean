/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

theorem impTrans (P Q R : Prop) :
    (P → Q) → (Q → R) → (P → R) := by
  intro hpq hqr hp
  have hq : Q := hpq hp
  have hr : R := hqr hq
  exact hr


example (P Q R : Prop) (hpq : P → Q) (hqr : Q → R) :
    P → R := by
  intro hp
  have hq : Q := by
    apply hpq
    exact hp
  exact hqr hq


example (P Q R : Prop) :
    (P → Q) → (Q → R) → (P → R) :=
  fun hpq hqr hp => hqr (hpq hp)


-- 연습문제 6.2.4 · 중간 명제를 이용한 증명
example (P Q R S : Prop)
    (hpq : P → Q) (hqr : Q → R) (hrs : R → S) : P → S := by
  sorry
