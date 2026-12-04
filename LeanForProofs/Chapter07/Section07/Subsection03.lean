/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- 연습문제 7.7.2 · 리스트에서 첫 번째 0까지의 길이
def countUntilZero : List Nat → Nat
  | [] => 0
  | x :: xs =>
    if x = 0 then 0
    else 1 + countUntilZero xs

#eval countUntilZero [2, 3, 0, 5]
#eval countUntilZero [1, 2, 3]
#eval countUntilZero [0, 1, 2]


theorem countUntilZeroLeLength (xs : List Nat) :
    countUntilZero xs ≤ xs.length := by
  sorry
