/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def square (x : Nat) : Nat :=
  x * x

private def sumOfSquares (x y : Nat) : Nat :=
  square x + square y


#eval sumOfSquares 3 4  -- 25
#eval square (2 + 3)    -- 25


-- 연습문제 3.1.2 · 세제곱의 계산 과정 나타내기
def cube (x : Nat) : Nat :=
  x * x * x
