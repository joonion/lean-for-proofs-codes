/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check @List.nil
#check @List.cons


inductive IndexedList (α : Type u) : Nat → Type u where
  | nil : IndexedList α 0
  | cons {n : Nat} :
      α → IndexedList α n → IndexedList α (n + 1)
