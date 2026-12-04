/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Decidable  -- Decidable (p : Prop) : Type
#print Decidable
#check Bool.Reflects  -- Bool.Reflects : Bool → Prop → Prop


#synth Decidable (3 < 5)
#synth Decidable (3 = 5)

def checkProp (P : Prop) [Decidable P] : Bool :=
  decide P

#eval checkProp (3 < 5)  -- true
#eval checkProp (5 < 3)  -- false
#eval checkProp (3 = 3)  -- true
#eval checkProp (3 = 5)  -- false


#eval decide (3 < 5 ∧ 2 = 2)  -- true
#eval decide (3 < 5 ∧ 2 = 3)  -- false
#eval decide (3 < 5 ∨ 2 = 3)  -- true
#eval decide (¬ (3 = 5))      -- true


example (P Q : Prop) [Decidable P] [Decidable Q] :
    decide (P ∧ Q) = (decide P && decide Q) := rfl

example (P Q : Prop) [Decidable P] [Decidable Q] :
    decide (P ∨ Q) = (decide P || decide Q) := rfl

example (P : Prop) [Decidable P] :
    decide (¬ P) = !decide P := rfl


noncomputable def classicalCheck (P : Prop) : Bool :=
  @decide P (Classical.propDecidable P)
