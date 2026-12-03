/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Decidable
#print Decidable
#check Bool.Reflects


#synth Decidable (3 < 5)
#synth Decidable (3 = 5)

def checkProp (P : Prop) [Decidable P] : Bool :=
  decide P

#eval checkProp (3 < 5)
#eval checkProp (5 < 3)
#eval checkProp (3 = 3)
#eval checkProp (3 = 5)


#eval decide (3 < 5 ∧ 2 = 2)
#eval decide (3 < 5 ∧ 2 = 3)
#eval decide (3 < 5 ∨ 2 = 3)
#eval decide (¬ (3 = 5))


example (P Q : Prop) [Decidable P] [Decidable Q] :
    decide (P ∧ Q) = (decide P && decide Q) := rfl

example (P Q : Prop) [Decidable P] [Decidable Q] :
    decide (P ∨ Q) = (decide P || decide Q) := rfl

example (P : Prop) [Decidable P] :
    decide (¬ P) = !decide P := rfl


noncomputable def classicalCheck (P : Prop) : Bool :=
  @decide P (Classical.propDecidable P)
