/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section07.Subsection03


#check IndexedList
#check @IndexedList.nil  -- {α : Type u_1} → IndexedList α 0
#check @IndexedList.cons


def indexedEmpty : IndexedList Nat 0 :=
  .nil

def indexedOne : IndexedList Nat 1 :=
  .cons 10 indexedEmpty

def indexedTwo : IndexedList Nat 2 :=
  .cons 20 indexedOne

def indexedThree : IndexedList Nat 3 :=
  .cons 30 indexedTwo


def IndexedList.length {α : Type u} {n : Nat}
    (_ : IndexedList α n) : Nat :=
  n

#eval indexedThree.length  -- 3


def IndexedList.map {α β : Type u}
    (f : α → β) {n : Nat}
    (xs : IndexedList α n) : IndexedList β n :=
  match xs with
  | .nil => .nil
  | .cons x rest => .cons (f x) (rest.map f)

#check indexedThree.map (fun x => x * 2)
