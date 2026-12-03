/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter01.Section01.Subsection02


namespace Chapter01Intro


def triangularFast (n : Nat) : Nat :=
  n * (n + 1) / 2


#eval (triangular 10, triangularFast 10)


#eval (triangular 100, triangularFast 100)


def triangularSpec (n result : Nat) : Prop :=
  result = triangular n


theorem triangularFast_correct (n : Nat) :
    triangularSpec n (triangularFast n) := by
  unfold triangularSpec triangularFast
  rw [← triangular_formula n]
  omega


end Chapter01Intro
