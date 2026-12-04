/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section03.Subsection01


namespace Chapter04Polymorphism


def identityImplicit {α : Type} (x : α) : α :=
  x

#eval identityImplicit 10      -- 10
#eval identityImplicit true    -- true
#eval identityImplicit "Lean"  -- "Lean"


#eval @identityImplicit Nat 10        -- 10
#eval @identityImplicit Int 10        -- 10
#eval identityImplicit (α := Int) 10  -- 10
#check @identityImplicit Int 10


#eval identity _ true           -- true
#eval @identityImplicit _ true  -- true


def emptyList {α : Type} : List α :=
  []

def nums : List Nat := emptyList
def flags : List Bool := emptyList

#check nums   -- Chapter04Polymorphism.nums : List Nat
#check flags  -- Chapter04Polymorphism.flags : List Bool


def knownList : List Nat := emptyList
#check knownList


-- 연습문제 4.3.2 · 암시적 타입 인수를 추론하고 지정하기
private def duplicateImplicit {α : Type} (x : α) : α × α :=
  (x, x)


#eval duplicateImplicit 3
#eval duplicateImplicit true
#eval @duplicateImplicit Int 3
#eval duplicateImplicit (α := String) "Lean"


end Chapter04Polymorphism
