/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def square (x : Nat) : Nat :=
  x * x


#eval square 3 + square 3  -- 18
#eval 9 + square 3         -- 18
#eval 9 + 9                -- 18
#eval 18                   -- 18


def squareSum₁ (x y : Nat) : Nat :=
  square x + square y

def squareSum₂ (x y : Nat) : Nat :=
  x * x + y * y

#eval squareSum₁ 3 4  -- 25
#eval squareSum₂ 3 4  -- 25
#eval squareSum₁ 5 6  -- 61
#eval squareSum₂ 5 6  -- 61


-- 연습문제 3.1.3 · 두 배를 만드는 식 비교하기
def double₁ (n : Nat) : Nat :=
  n + n

def double₂ (n : Nat) : Nat :=
  2 * n
