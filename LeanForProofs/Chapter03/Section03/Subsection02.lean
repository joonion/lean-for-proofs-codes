/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def safeSub (x y : Nat) : Option Nat :=
  if x ≥ y then
    some (x - y)
  else
    none

#eval safeSub 7 3
#eval safeSub 3 7
#eval safeSub 3 3


def getOrZero (result : Option Nat) : Nat :=
  match result with
  | some n => n
  | none => 0

#eval getOrZero (safeSub 7 3)
#eval getOrZero (safeSub 3 7)


def value₁ : Sum Nat Bool := Sum.inl 10
def value₂ : Sum Nat Bool := Sum.inr true

#check value₁
#check value₂
#eval value₁
#eval value₂
