/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace AlgorithmCost


def insertCost (x : Nat) : List Nat → Nat
  | [] => 0
  | y :: ys =>
    if x ≤ y then 1
    else insertCost x ys + 1

#eval insertCost 1 [2, 4, 6, 8]  -- 1
#eval insertCost 5 [2, 4, 6, 8]  -- 3
#eval insertCost 9 [2, 4, 6, 8]  -- 4


theorem insertCost_le_length (x : Nat) (xs : List Nat) :
    insertCost x xs ≤ xs.length := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons y ys ih =>
    by_cases h : x ≤ y
    · simp [insertCost, h]
    · simpa [insertCost, h] using Nat.succ_le_succ ih


end AlgorithmCost
