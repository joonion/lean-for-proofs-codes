/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def ChoiceType (b : Bool) : Type :=
  match b with
  | true => Nat
  | false => String

#check ChoiceType        -- ChoiceType (b : Bool) : Type
#check ChoiceType true   -- ChoiceType true : Type
#check ChoiceType false  -- ChoiceType false : Type


#reduce (types := true) ChoiceType true   -- Nat
#reduce (types := true) ChoiceType false  -- String

def choiceNumber : ChoiceType true := (10 : Nat)
def choiceMessage : ChoiceType false := "Lean"


def IndexType (n : Nat) : Type :=
  Fin n

#check IndexType    -- IndexType (n : Nat) : Type
#check IndexType 3  -- IndexType 3 : Type
#check IndexType 5  -- IndexType 5 : Type
