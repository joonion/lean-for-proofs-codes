/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (P : Prop) : P → P :=
  fun hp => hp

example (P : Prop) : P → P := by
  intro hp
  exact hp


example (P Q : Prop) (hpq : P → Q) (hp : P) : Q :=
  hpq hp


-- 연습문제 6.2.2 · 함의의 도입과 제거
example (P Q : Prop) : P → Q → P := by
  sorry
