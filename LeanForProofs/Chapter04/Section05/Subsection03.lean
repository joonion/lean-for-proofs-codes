/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def P : Prop := 2 + 3 = 5

theorem hP : P := rfl

#check P
#check hP
#print hP


theorem keepProof (P : Prop) (h : P) : P :=
  h

#check keepProof
#check keepProof True True.intro


theorem checkSum : 2 + 3 = 5 :=
  rfl

#check checkSum


example (P : Prop) (h₁ h₂ : P) : h₁ = h₂ :=
  rfl
