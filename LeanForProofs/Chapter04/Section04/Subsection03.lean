/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def ChoiceType (b : Bool) : Type :=
  match b with
  | true => Nat
  | false => String

#check ChoiceType
#check ChoiceType true
#check ChoiceType false


#reduce (types := true) ChoiceType true
#reduce (types := true) ChoiceType false

def choiceNumber : ChoiceType true := (10 : Nat)
def choiceMessage : ChoiceType false := "Lean"


def IndexType (n : Nat) : Type :=
  Fin n

#check IndexType
#check IndexType 3
#check IndexType 5
