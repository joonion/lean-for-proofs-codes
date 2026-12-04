/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter06.Section04.Subsection04
import LeanForProofs.Chapter06.Section07.Subsection03


#check Classical.byContradiction

example (P : Prop) (h : ¬ ¬ P) : P :=
  Classical.byContradiction h

example (P : Prop) (h : ¬ ¬ P) : P := by
  apply Classical.byContradiction
  intro hnp
  exact h hnp


theorem contrapositiveIff (P Q : Prop) :
    (P → Q) ↔ (¬ Q → ¬ P) := by
  constructor
  · exact contraposition P Q
  · intro h hp
    apply Classical.byContradiction
    intro hnq
    exact h hnq hp


theorem classicalExists (α : Type) (P : α → Prop) :
    ¬ (∀ x, ¬ P x) → ∃ x, P x := by
  intro h
  apply Classical.byContradiction
  intro hne
  apply h
  intro x hp
  exact hne ⟨x, hp⟩


#print axioms doubleNegIntro
#print axioms doubleNegElim
#print axioms contrapositiveIff


-- 연습문제 6.7.4 · 고전적 존재 증명
example (α : Type) (P : α → Prop) :
    ¬ (∀ x, P x) → ∃ x, ¬ P x := by
  sorry
