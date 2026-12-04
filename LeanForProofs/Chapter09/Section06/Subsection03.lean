/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section06.Subsection06
import LeanForProofs.Chapter09.Section06.Subsection02


namespace AlgorithmCost


def insertionSortCost : List Nat → Nat
  | [] => 0
  | x :: xs =>
    insertionSortCost xs + insertCost x (insertionSort xs)

#eval insertionSortCost [1, 2, 3, 4, 5]  -- 4
#eval insertionSortCost [5, 4, 3, 2, 1]  -- 10


def insertWithCost (x : Nat) : List Nat → List Nat × Nat
  | [] => ([x], 0)
  | y :: ys =>
    if x ≤ y then (x :: y :: ys, 1)
    else
      let (zs, c) := insertWithCost x ys
      (y :: zs, c + 1)

def insertionSortWithCost : List Nat → List Nat × Nat
  | [] => ([], 0)
  | x :: xs =>
    let (ys, c₁) := insertionSortWithCost xs
    let (zs, c₂) := insertWithCost x ys
    (zs, c₁ + c₂)

#eval insertionSortWithCost [1, 2, 3, 4, 5]
#eval insertionSortWithCost [5, 4, 3, 2, 1]


-- 연습문제 9.6.2 · 계산 결과와 계산 비용의 일치
#check ∀ xs : List Nat,
  (insertionSortWithCost xs).1 = insertionSort xs

#check ∀ xs : List Nat,
  (insertionSortWithCost xs).2 = insertionSortCost xs


end AlgorithmCost
