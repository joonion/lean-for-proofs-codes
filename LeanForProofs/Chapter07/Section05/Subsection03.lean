/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section02.Subsection03
import LeanForProofs.Chapter07.Section05.Subsection01


#eval sumAcc [] 5  -- 5
#eval sumRec []    -- 0

#check ∀ (xs : List Nat) (acc : Nat),
  sumAcc xs acc = acc + sumRec xs


theorem sumAccGeneral (xs : List Nat) (acc : Nat) :
    sumAcc xs acc = acc + sumRec xs := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    rw [sumAcc, sumRec]
    rw [ih (acc + x), addAssoc]


theorem sumAccEq (xs : List Nat) :
    sumAcc xs 0 = sumRec xs := by
  rw [sumAccGeneral, zeroAdd]


example (xs : List Nat) (acc : Nat) :
    sumAcc xs acc = acc + sumRec xs := by
  revert acc
  induction xs with
  | nil =>
    intro acc
    rfl
  | cons x xs ih =>
    intro acc
    rw [sumAcc, sumRec, ih (acc + x), addAssoc]


-- 연습문제 7.5.2 · 리스트의 길이
def lengthAcc {α : Type} : List α → Nat → Nat
  | [], acc => acc
  | _ :: xs, acc => lengthAcc xs (acc + 1)


theorem lengthAccEq {α : Type} (xs : List α) :
    lengthAcc xs 0 = xs.length := by
  sorry
