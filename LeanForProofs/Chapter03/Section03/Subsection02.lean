/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def safeSub (x y : Nat) : Option Nat :=
  if x ≥ y then
    some (x - y)
  else
    none

#eval safeSub 7 3  -- some 4
#eval safeSub 3 7  -- none
#eval safeSub 3 3  -- some 0


def getOrZero (result : Option Nat) : Nat :=
  match result with
  | some n => n
  | none => 0

#eval getOrZero (safeSub 7 3)  -- 4
#eval getOrZero (safeSub 3 7)  -- 0


def value₁ : Sum Nat Bool := Sum.inl 10
def value₂ : Sum Nat Bool := Sum.inr true

#check value₁  -- value₁ : Nat ⊕ Bool
#check value₂  -- value₂ : Nat ⊕ Bool
#eval value₁   -- Sum.inl 10
#eval value₂   -- Sum.inr true
