/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

theorem and_comm_example (P Q : Prop) :
    P ∧ Q → Q ∧ P := by
  intro h
  constructor
  · exact h.right
  · exact h.left


-- 연습문제 1.4.4 · 같은 가정으로 두 목표 해결하기
theorem and_duplicate (P : Prop) : P → P ∧ P := by
  intro h
  constructor
  · sorry
  · sorry
