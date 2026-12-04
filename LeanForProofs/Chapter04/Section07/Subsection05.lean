/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section07.Subsection04


def listFirst? {α : Type u} (xs : List α) : Option α :=
  match xs with
  | [] => none
  | x :: _ => some x

def IndexedList.head {α : Type u} {n : Nat}
    (xs : IndexedList α (n + 1)) : α :=
  match xs with
  | .cons x _ => x

#eval listFirst? ([] : List Nat)  -- none
#eval indexedThree.head           -- 30


#check @Vector.get

def safeGet {α : Type u} {n : Nat}
    (xs : Vector α n) (i : Fin n) : α :=
  xs.get i

def scores : Vector Nat 4 :=
  #v[85, 92, 78, 95]

#eval safeGet scores 0  -- 85
#eval safeGet scores 1  -- 92
#eval safeGet scores 3  -- 95


def inBoundsIndex : Fin 4 := 3
#eval safeGet scores inBoundsIndex  -- 95
#eval safeGet scores 4              -- 85


#eval scores.toArray[2]?  -- some 78
#eval scores.toArray[4]?  -- none


-- 연습문제 4.7.3 · 인덱스를 갖는 귀납적 타입족 활용하기
def IndexedList.tail {α : Type u} {n : Nat}
    (xs : IndexedList α (n + 1)) : IndexedList α n :=
  sorry


-- 연습문제 4.7.4 · 안전한 벡터 연산 정의하기
def firstElement {α : Type u} {n : Nat}
    (xs : Vector α (n + 1)) : α :=
  sorry

def lastElement {α : Type u} {n : Nat}
    (xs : Vector α (n + 1)) : α :=
  sorry
