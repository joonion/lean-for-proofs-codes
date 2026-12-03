/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def add (x y : Nat) : Nat :=
  x + y

def addCurried : Nat → Nat → Nat :=
  fun x => fun y => x + y

def addPair : Nat × Nat → Nat :=
  fun p => p.1 + p.2

#check add
#check add 3
#check add 3 4
#eval addCurried 3 4
#eval addPair (3, 4)


def addThree : Nat → Nat := add 3

def double₁ (x : Nat) : Nat := 2 * x

def multiply (x y : Nat) : Nat := x * y

def double₂ : Nat → Nat := multiply 2

#eval addThree 10
#eval addThree 20
#eval double₁ 7
#eval double₂ 7


-- 연습문제 3.5.2 · 밑을 고정하여 거듭제곱 함수 만들기
def power (base exponent : Nat) : Nat :=
  base ^ exponent
