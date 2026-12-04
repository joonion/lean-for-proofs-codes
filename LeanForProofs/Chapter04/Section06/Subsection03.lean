/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section06.Subsection02


#eval four.val        -- 4
#check four.property  -- four.property : four.val % 2 = 0


theorem evenFour : four.val % 2 = 0 :=
  four.property

theorem evenProperty (n : EvenNat) : n.val % 2 = 0 :=
  n.property


def evenValue : Nat := four.val
def coercedEvenValue : Nat := four

#print coercedEvenValue
#eval Nat.succ four  -- 5


def positiveSucc (n : Nat) : PositiveNat :=
  ⟨n + 1, Nat.zero_lt_succ n⟩

def incrementPositive (n : PositiveNat) : PositiveNat :=
  ⟨n.val + 1, Nat.zero_lt_succ n.val⟩

#eval (positiveSucc 0).val          -- 1
#eval (positiveSucc 5).val          -- 6
#eval (incrementPositive five).val  -- 6
