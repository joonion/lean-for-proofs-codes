/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter06.Section08.Subsection03


def InRange (n : Nat) : Prop :=
  2 ≤ n ∧ n < 10

def isInRange (n : Nat) : Bool :=
  decide (2 ≤ n) && decide (n < 10)

#eval isInRange 1   -- false
#eval isInRange 2   -- true
#eval isInRange 5   -- true
#eval isInRange 9   -- true
#eval isInRange 10  -- false


theorem isInRangeCorrect (n : Nat) :
    isInRange n = true ↔ InRange n := by
  change decide (2 ≤ n ∧ n < 10) = true ↔
    (2 ≤ n ∧ n < 10)
  exact decideCorrect (2 ≤ n ∧ n < 10)


#guard isInRange 1 = false
#guard isInRange 2 = true
#guard isInRange 9 = true
#guard isInRange 10 = false


-- 연습문제 6.8.3 · 불리언 함수의 정확성 증명
def OutsideRange (n : Nat) : Prop :=
  n ≤ 5 ∨ 15 ≤ n

def isOutsideRange (n : Nat) : Bool :=
  sorry

theorem isOutsideRangeCorrect (n : Nat) :
    isOutsideRange n = true ↔ OutsideRange n := by
  sorry
