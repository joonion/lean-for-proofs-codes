/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section02.Subsection03


namespace AlgorithmCost


def linearSearchCost (target : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs =>
    if x == target then 1
    else linearSearchCost target xs + 1

#eval linearSearchCost 3 [3, 7, 2, 9, 5]  -- 1
#eval linearSearchCost 9 [3, 7, 2, 9, 5]  -- 4
#eval linearSearchCost 4 [3, 7, 2, 9, 5]  -- 5


theorem linearSearchCost_eq_withCost
    (target : Nat) (xs : List Nat) :
    linearSearchCost target xs =
      (linearSearchWithCost target xs).2 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x = target
    · simp [linearSearchCost, linearSearchWithCost, h]
    · simp [linearSearchCost, linearSearchWithCost, h, ih]


theorem linearSearchCost_le_length
    (target : Nat) (xs : List Nat) :
    linearSearchCost target xs ≤ xs.length := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    by_cases h : x = target
    · simp [linearSearchCost, h]
    · simpa [linearSearchCost, h] using Nat.succ_le_succ ih

theorem linearSearchWithCost_snd_le_length
    (target : Nat) (xs : List Nat) :
    (linearSearchWithCost target xs).2 ≤ xs.length := by
  rw [← linearSearchCost_eq_withCost]
  exact linearSearchCost_le_length target xs


end AlgorithmCost
