/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def add (x y : Nat) : Nat :=
  x + y

def addCurried : Nat → Nat → Nat :=
  fun x => fun y => x + y

def addPair : Nat × Nat → Nat :=
  fun p => p.1 + p.2

#check add            -- add (x y : Nat) : Nat
#check add 3          -- add 3 : Nat → Nat
#check add 3 4        -- add 3 4 : Nat
#eval addCurried 3 4  -- 7
#eval addPair (3, 4)  -- 7


def addThree : Nat → Nat := add 3

def double₁ (x : Nat) : Nat := 2 * x

def multiply (x y : Nat) : Nat := x * y

def double₂ : Nat → Nat := multiply 2

#eval addThree 10  -- 13
#eval addThree 20  -- 23
#eval double₁ 7    -- 14
#eval double₂ 7    -- 14


-- 연습문제 3.5.2 · 밑을 고정하여 거듭제곱 함수 만들기
def power (base exponent : Nat) : Nat :=
  base ^ exponent
