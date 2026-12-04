/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section02.Subsection01


theorem maxSpec_iff_eq_max (a b r : Nat) :
    MaxSpec a b r ↔ r = max a b := by
  unfold MaxSpec
  rw [Nat.max_def]
  split
  · omega
  · omega


def SqrtSpec (n r : Nat) : Prop :=
  r * r ≤ n ∧ n < (r + 1) * (r + 1)

example : SqrtSpec 20 4 := by
  unfold SqrtSpec
  decide

example : ¬ SqrtSpec 25 4 := by
  unfold SqrtSpec
  decide


def BetweenSpec (a b r : Nat) : Prop :=
  a ≤ r ∧ r ≤ b


theorem betweenSpec_has_result (a b : Nat) :
    (∃ r : Nat, BetweenSpec a b r) ↔ a ≤ b := by
  constructor
  · intro h
    rcases h with ⟨r, lower, upper⟩
    exact Nat.le_trans lower upper
  · intro h
    exact ⟨a, Nat.le_refl a, h⟩
