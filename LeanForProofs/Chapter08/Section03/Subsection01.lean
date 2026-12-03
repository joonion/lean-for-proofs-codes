/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section02.Subsection03


def BetweenPre (a b : Nat) : Prop :=
  a ≤ b


#eval (17 : Nat) / 5
#eval (17 : Nat) % 5

#eval (17 : Nat) / 0
#eval (17 : Nat) % 0


def DivPre (_a b : Nat) : Prop :=
  b ≠ 0
