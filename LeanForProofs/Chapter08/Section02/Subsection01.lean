/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section01.Subsection02


open Chapter08Correctness


def MaxSpec (a b r : Nat) : Prop :=
  a ≤ r ∧ b ≤ r ∧ (r = a ∨ r = b)

#check MaxSpec  -- MaxSpec (a b r : Nat) : Prop


theorem maxOfTwo_satisfies_spec (a b : Nat) :
    MaxSpec a b (maxOfTwo a b) :=
  maxOfTwo_correct a b
