/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def square (n : Nat) : Nat :=
  n * n


def rectangleArea (w h : Nat) : Nat :=
  w * h

def doubleIf (n : Nat) (flag : Bool) : Nat :=
  if flag then n * 2 else n

def isEven (n : Nat) : Bool :=
  n % 2 == 0


def squareInferred (n : Nat) :=
  n * n

#check squareInferred  -- squareInferred (n : Nat) : Nat
