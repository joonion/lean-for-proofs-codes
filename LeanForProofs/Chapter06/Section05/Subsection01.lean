/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def Positive (n : Nat) : Prop := n > 0

#check Positive
#check Positive 3
#check Positive 5
#check Positive 0


section
variable (α : Type) (P : α → Prop) (x : α)

#check P
#check P x
end


def LessThan (a b : Nat) : Prop := a < b

#check LessThan
#check LessThan 3 5


def isPositive (n : Nat) : Bool := n != 0

#eval isPositive 3
#eval isPositive 0
