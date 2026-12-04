/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter06.Section06.Subsection02


example (α : Type) (P : α → Prop) (Q : Prop)
    (h : ∃ x, P x) (hpq : ∀ x, P x → Q) : Q :=
  Exists.elim h (fun w hw => hpq w hw)

example (α : Type) (P : α → Prop) (Q : Prop)
    (h : ∃ x, P x) (hpq : ∀ x, P x → Q) : Q :=
  match h with
  | ⟨w, hw⟩ => hpq w hw


example (α : Type) (P : α → Prop) (Q : Prop)
    (h : ∃ x, P x) (hpq : ∀ x, P x → Q) : Q := by
  rcases h with ⟨w, hw⟩
  exact hpq w hw


theorem evenAdd (a b : Nat)
    (ha : EvenN a) (hb : EvenN b) : EvenN (a + b) := by
  rcases ha with ⟨k, hk⟩
  rcases hb with ⟨l, hl⟩
  refine ⟨k + l, ?_⟩
  calc
    a + b = 2 * k + 2 * l := by rw [hk, hl]
    _ = 2 * (k + l) := by rw [Nat.mul_add]


def solution : { n : Nat // n + 1 = 5 } := ⟨4, rfl⟩

#eval solution.val  -- 4


-- 연습문제 6.6.3 · 존재 명제의 도입과 제거
example (a b : Nat)
    (ha : OddN a) (hb : OddN b) : EvenN (a + b) := by
  sorry
