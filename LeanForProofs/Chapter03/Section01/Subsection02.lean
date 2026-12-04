/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def square (x : Nat) : Nat :=
  x * x


#eval square 3  -- 9
#eval square 3  -- 9
#eval square 3  -- 9


def squareWithPrint (x : Nat) : IO Nat := do
  IO.println "Calculating the square"
  return x * x

#eval squareWithPrint 3


#check (square)           -- square : Nat → Nat
#check (squareWithPrint)  -- squareWithPrint : Nat → IO Nat
#check squareWithPrint 3  -- squareWithPrint 3 : IO Nat


def immutableExample (n : Nat) : Nat :=
  let x := n
  let y := x + 1
  x + y

#eval immutableExample 3  -- 7


-- 연습문제 3.1.1 · 순수 함수와 출력 동작 비교하기
def double (n : Nat) : Nat :=
  n + n

def doubleWithPrint (n : Nat) : IO Nat := do
  IO.println n
  return n + n
