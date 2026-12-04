/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section03.Subsection03


namespace Chapter04Polymorphism


#check List    -- List.{u} (α : Type u) : Type u
#check Option  -- Option.{u} (α : Type u) : Type u
#check Prod
#check Fin  -- Fin (n : Nat) : Type
#check Nat  -- Nat : Type


def PairOf (α : Type) : Type :=
  α × α

#check PairOf
#check PairOf Nat   -- PairOf Nat : Type
#check PairOf Bool  -- PairOf Bool : Type

def coordinates : PairOf Nat := (3, 5)
#eval coordinates  -- (3, 5)


section
universe u

def identityU {α : Type u} (x : α) : α :=
  x
end

#check identityU
#check identityU 10    -- identityU 10 : Nat
#check identityU true  -- identityU true : Bool
#check identityU Nat   -- identityU Nat : Type
#check identityU Type  -- identityU Type : Type 1


#check id             -- id.{u} {α : Sort u} (a : α) : α
#check id True.intro  -- id True.intro : True


#check Prod Nat Bool       -- Nat × Bool : Type
#check Prod Nat Type       -- Nat × Type : Type 1
#check Prod Type (Type 1)  -- Type × Type 1 : Type 2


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
