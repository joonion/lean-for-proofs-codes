/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section03.Subsection03


namespace Chapter04Polymorphism


#check List
#check Option
#check Prod
#check Fin
#check Nat


def PairOf (α : Type) : Type :=
  α × α

#check PairOf
#check PairOf Nat
#check PairOf Bool

def coordinates : PairOf Nat := (3, 5)
#eval coordinates


section
universe u

def identityU {α : Type u} (x : α) : α :=
  x
end

#check identityU
#check identityU 10
#check identityU true
#check identityU Nat
#check identityU Type


#check id
#check id True.intro


#check Prod Nat Bool
#check Prod Nat Type
#check Prod Type (Type 1)


#check identity
#check ((n : Nat) → Fin (n + 1))


-- 연습문제 4.3.3 · 타입 생성자와 유니버스 수준 확인하기
#check List Nat
#check List Type
#check Option Bool
#check Option Type
#check Prod Nat Bool
#check Prod Nat Type
#check Prod Type (Type 1)


universe u
def duplicateU {α : Type u} (x : α) : α × α :=
  sorry

#check duplicateU 3
#check duplicateU Nat
#check duplicateU Type


end Chapter04Polymorphism
