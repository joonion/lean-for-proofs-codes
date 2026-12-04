/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section03.Subsection02


namespace AlgorithmCost


def reverseFastCost {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => reverseFastCost xs + 1

theorem reverseFastCost_eq_length
    {α : Type} (xs : List α) :
    reverseFastCost xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [reverseFastCost, ih]

def reverseFastCostBySize (n : Nat) : Nat :=
  n


end AlgorithmCost
