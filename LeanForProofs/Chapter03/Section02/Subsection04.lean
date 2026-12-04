/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter03.Section02.Subsection02


private def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n


def factorialAux : Nat → Nat → Nat
  | 0, acc => acc
  | n + 1, acc => factorialAux n ((n + 1) * acc)

def factorialTR (n : Nat) : Nat :=
  factorialAux n 1

#eval factorial 5     -- 120
#eval factorialTR 5   -- 120
#eval factorial 10    -- 3628800
#eval factorialTR 10  -- 3628800


-- 연습문제 3.2.4 · 자연수의 합을 꼬리 재귀로 구하기
def sumToAux : Nat → Nat → Nat := sorry

def sumToTR (n : Nat) : Nat :=
  sumToAux n 0
