/-
Copyright (c) 2026 Joonion Bae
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
#eval (choose true : Nat)      -- 0
#eval (choose false : String)  -- "Lean"


def fixedChoice (b : Bool) : ChoiceType b :=
  match b with
  | true => (0 : Nat)
  | false => "Lean"

#eval (fixedChoice true : Nat)      -- 0
#eval (fixedChoice false : String)  -- "Lean"


def zeroIndex (n : Nat) : Fin (n + 1) :=
  0

#check zeroIndex
#check zeroIndex 3       -- zeroIndex 3 : Fin (3 + 1)
#check zeroIndex 5       -- zeroIndex 5 : Fin (5 + 1)
#eval (zeroIndex 3).val  -- 0
#eval (zeroIndex 5).val  -- 0


#eval (5 : Fin 3).val  -- 2


def AddZeroSpec (n : Nat) : Prop :=
  n + 0 = n

#check AddZeroSpec    -- AddZeroSpec (n : Nat) : Prop
#check AddZeroSpec 3  -- AddZeroSpec 3 : Prop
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
