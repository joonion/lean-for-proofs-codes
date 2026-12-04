/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (P Q : Prop) (hp : P) (hpq : P → Q) : Q :=
  hpq hp

example (P Q : Prop) (hp : P) (hpq : P → Q) : Q := by
  exact hpq hp


-- 연습문제 6.1.3 · 논리적 추론 수행하기
example (P Q R : Prop) (hp : P)
    (hpq : P → Q) (hqr : Q → R) : R := by
  sorry
