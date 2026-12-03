/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def num1 : Nat := 10
def num2 : Int := 10

#check num1
#check num2


def num3 := 10
def flag := true
def message := "Lean"
def inc := fun n : Nat => n + 1

#check num3
#check flag
#check message
#check inc


#check 10
#check (10 : Nat)
#check (10 : Int)
#check (10 : Float)


def invalid : Nat := 10

#check invalid


#check 3
#check Nat
#check Type
