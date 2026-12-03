/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def square (x : Nat) : Nat :=
  x * x

def f : Nat → Nat := square

#check square
#check square 5
#check f
#check f 5
#eval square 5
#eval f 5


def increment (x : Nat) : Nat :=
  x + 1

def double (x : Nat) : Nat :=
  x * 2

def operations : List (Nat → Nat) :=
  [increment, double, square]

#eval operations.length
