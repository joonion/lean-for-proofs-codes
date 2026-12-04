/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def Positive (n : Nat) : Prop := n > 0

#check Positive    -- Positive (n : Nat) : Prop
#check Positive 3  -- Positive 3 : Prop
#check Positive 5  -- Positive 5 : Prop
#check Positive 0  -- Positive 0 : Prop


section
variable (α : Type) (P : α → Prop) (x : α)

#check P    -- P : α → Prop
#check P x  -- P x : Prop
end


def LessThan (a b : Nat) : Prop := a < b

#check LessThan      -- LessThan (a b : Nat) : Prop
#check LessThan 3 5  -- LessThan 3 5 : Prop


def isPositive (n : Nat) : Bool := n != 0

#eval isPositive 3  -- true
#eval isPositive 0  -- false
