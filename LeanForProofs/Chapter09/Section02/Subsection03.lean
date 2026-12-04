/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace AlgorithmCost


def listLengthWithCost {α : Type} : List α → Nat × Nat
  | [] => (0, 0)
  | _ :: xs =>
    let (result, cost) := listLengthWithCost xs
    (result + 1, cost + 1)

#eval listLengthWithCost [10, 20, 30, 40]  -- (4, 4)


def linearSearchWithCost
    (target : Nat) : List Nat → Bool × Nat
  | [] => (false, 0)
  | x :: xs =>
    if x == target then (true, 1)
    else
      let (result, cost) := linearSearchWithCost target xs
      (result, cost + 1)

#eval linearSearchWithCost 3 [3, 7, 2, 9, 5]  -- (true, 1)
#eval linearSearchWithCost 9 [3, 7, 2, 9, 5]  -- (true, 4)
#eval linearSearchWithCost 4 [3, 7, 2, 9, 5]  -- (false, 5)


-- 연습문제 9.2.3 · 최댓값과 비교 횟수 함께 구하기
def listMax : List Nat → Nat
  | [] => 0
  | x :: xs =>
    let m := listMax xs
    if x ≤ m then m else x


end AlgorithmCost
