/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check @List.nil   -- @List.nil : {α : Type u_1} → List α
#check @List.cons  -- {α : Type u_1} → α → List α → List α


inductive IndexedList (α : Type u) : Nat → Type u where
  | nil : IndexedList α 0
  | cons {n : Nat} :
      α → IndexedList α n → IndexedList α (n + 1)
