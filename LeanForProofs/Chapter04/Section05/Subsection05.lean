/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section05.Subsection03
import LeanForProofs.Chapter04.Section05.Subsection04


def number : Nat := 5

theorem sumIsFive : P :=
  proofIdentity P hP

#check number     -- number : Nat
#check P          -- P : Prop
#check sumIsFive  -- sumIsFive : P


theorem anotherProof : 2 + 3 = 5 :=
  sumIsFive

#check anotherProof  -- anotherProof : 2 + 3 = 5

example : P := sumIsFive
example : Nat := number + 1


theorem truth1 : True :=
  True.intro

theorem truth2 : True := by
  exact True.intro


def positiveValue : Nat := 5

theorem positiveValueProof : positiveValue > 0 :=
  Nat.zero_lt_succ 4


def positiveNumber : {n : Nat // n > 0} :=
  ⟨positiveValue, positiveValueProof⟩

#check positiveNumber  -- positiveNumber : { n // n > 0 }


-- 연습문제 4.5.3 · 함수를 이용하여 증명 항 구성하기
theorem identityProp (P : Prop) : P → P :=
  sorry

theorem implicationApply (P Q : Prop)
    (h : P → Q) (hp : P) : Q :=
  sorry

example : True → True :=
  sorry
