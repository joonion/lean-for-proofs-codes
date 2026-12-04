/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section01.Subsection01


open Chapter08Correctness


#guard maxOfTwo 3 5 == 5
#guard maxOfTwo 7 2 == 7
#guard maxOfTwo 4 4 == 4


def maxOfTwoWrong (a b : Nat) : Nat :=
  if a ≤ b then b
  else if b = 0 then 0
  else a

#guard maxOfTwoWrong 3 5 == 5
#guard maxOfTwoWrong 7 2 == 7
#guard maxOfTwoWrong 4 4 == 4

#eval maxOfTwoWrong 5 0  -- 0


theorem maxOfTwo_correct (a b : Nat) :
    a ≤ maxOfTwo a b ∧
    b ≤ maxOfTwo a b ∧
    (maxOfTwo a b = a ∨ maxOfTwo a b = b) := by
  unfold maxOfTwo
  split
  · omega
  · omega


-- 연습문제 8.1.4 · 정수 절댓값 함수의 정확성
def absInt (x : Int) : Int :=
  if x < 0 then -x else x
