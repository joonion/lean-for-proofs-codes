/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def num1 : Nat := 10
def num2 : Int := 10

#check num1  -- num1 : Nat
#check num2  -- num2 : Int


def num3 := 10
def flag := true
def message := "Lean"
def inc := fun n : Nat => n + 1

#check num3     -- num3 : Nat
#check flag     -- flag : Bool
#check message  -- message : String
#check inc      -- inc (n : Nat) : Nat


#check 10            -- 10 : Nat
#check (10 : Nat)    -- 10 : Nat
#check (10 : Int)    -- 10 : Int
#check (10 : Float)  -- 10 : Float


def invalid : Nat := 10

#check invalid  -- invalid : Nat


#check 3     -- 3 : Nat
#check Nat   -- Nat : Type
#check Type  -- Type : Type 1
