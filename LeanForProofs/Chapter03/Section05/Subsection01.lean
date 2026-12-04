/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def square (x : Nat) : Nat :=
  x * x

def f : Nat → Nat := square

#check square    -- HigherOrderValues.square (x : Nat) : Nat
#check square 5  -- square 5 : Nat
#check f         -- HigherOrderValues.f : Nat → Nat
#check f 5       -- f 5 : Nat
#eval square 5   -- 25
#eval f 5        -- 25


def increment (x : Nat) : Nat :=
  x + 1

def double (x : Nat) : Nat :=
  x * 2

def operations : List (Nat → Nat) :=
  [increment, double, square]

#eval operations.length  -- 3
