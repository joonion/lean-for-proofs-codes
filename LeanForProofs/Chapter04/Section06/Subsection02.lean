/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section06.Subsection01


def five : PositiveNat :=
  Subtype.mk 5 (Nat.zero_lt_succ 4)

#check @Subtype.mk


def seven : PositiveNat :=
  ⟨7, Nat.zero_lt_succ 6⟩


def four : EvenNat := ⟨4, rfl⟩
def six : EvenNat := ⟨6, rfl⟩
def eight : EvenNat := ⟨8, rfl⟩


def twelve : EvenNat :=
  ⟨12, rfl⟩

#check twelve  -- twelve : EvenNat


def makePositive (n : Nat) (h : n > 0) : PositiveNat :=
  ⟨n, h⟩

def ten : PositiveNat :=
  makePositive 10 (Nat.zero_lt_succ 9)
