/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section04.Subsection03


def choose (b : Bool) : ChoiceType b :=
  match b with
  | true => (0 : Nat)
  | false => "Lean"

#check choose
#check choose true
#check choose false
#eval (choose true : Nat)
#eval (choose false : String)


def fixedChoice (b : Bool) : ChoiceType b :=
  match b with
  | true => (0 : Nat)
  | false => "Lean"

#eval (fixedChoice true : Nat)
#eval (fixedChoice false : String)


def zeroIndex (n : Nat) : Fin (n + 1) :=
  0

#check zeroIndex
#check zeroIndex 3
#check zeroIndex 5
#eval (zeroIndex 3).val
#eval (zeroIndex 5).val


#eval (5 : Fin 3).val


def AddZeroSpec (n : Nat) : Prop :=
  n + 0 = n

#check AddZeroSpec
#check AddZeroSpec 3
#check (n : Nat) → AddZeroSpec n


-- 연습문제 4.4.4 · 타입족에 따라 기본값 정하기
private def NumberType (n : Nat) : Type :=
  match n with
  | 0 => Bool
  | 1 => Nat
  | _ + 2 => String

private def numberDefault (n : Nat) : NumberType n :=
  match n with
  | 0 => false
  | 1 => (100 : Nat)
  | _ + 2 => "Lean"


#eval (numberDefault 0 : Bool)
#eval (numberDefault 1 : Nat)
#eval (numberDefault 2 : String)
