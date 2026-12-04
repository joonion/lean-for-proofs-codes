/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section03.Subsection02
import LeanForProofs.Chapter07.Section04.Subsection02


def revAcc {α : Type} : List α → List α → List α
  | [], acc => acc
  | x :: xs, acc => revAcc xs (x :: acc)


#eval revAcc [1, 2, 3] []         -- [3, 2, 1]
#eval revAcc [1, 2, 3] [7]        -- [3, 2, 1, 7]
#eval revAcc [1, 2, 3] [7, 8]     -- [3, 2, 1, 7, 8]
#eval revAcc [1, 2, 3] [7, 8, 9]  -- [3, 2, 1, 7, 8, 9]


theorem revAccGeneral {α : Type} (xs acc : List α) :
    revAcc xs acc = revRec xs ++ acc := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    rw [revAcc, revRec, ih (x :: acc), List.append_assoc]
    rfl

theorem revAccEq {α : Type} (xs : List α) :
    revAcc xs [] = revRec xs := by
  rw [revAccGeneral, appendNil]


-- 연습문제 7.5.3 · 누적 리스트의 길이
theorem revAccLength {α : Type} (xs acc : List α) :
    (revAcc xs acc).length = xs.length + acc.length := by
  sorry


-- 연습문제 7.5.4 · 누적 매개변수를 이용한 팩토리얼
def factorialAcc : Nat → Nat → Nat
  | 0, acc => acc
  | n + 1, acc => factorialAcc n (acc * (n + 1))


theorem factorialAccEq (n : Nat) :
    factorialAcc n 1 = factorial n := by
  sorry
