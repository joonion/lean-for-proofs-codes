/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section03.Subsection01


def DivPost (a b q r : Nat) : Prop :=
  a = b * q + r ∧ r < b

example : DivPost 17 5 3 2 := by
  unfold DivPost
  decide

example : ¬ DivPost 17 0 0 17 := by
  unfold DivPost
  decide
