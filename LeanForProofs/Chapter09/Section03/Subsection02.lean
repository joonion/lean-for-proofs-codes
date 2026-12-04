/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section03.Subsection04
import LeanForProofs.Chapter09.Section02.Subsection01
import LeanForProofs.Chapter09.Section02.Subsection02


namespace AlgorithmCost


theorem listLengthCost_eq_length
    {α : Type} (xs : List α) :
    listLengthCost xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [listLengthCost, List.length_cons, ih,
      Nat.add_comm]


theorem reverseSlowCost_eq_bySize
    {α : Type} (xs : List α) :
    reverseSlowCost xs = reverseCostBySize xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [reverseSlowCost, List.length_cons,
      reverseCostBySize, ih, Nat.add_assoc]


theorem reverseCostBySize_formula (n : Nat) :
    2 * reverseCostBySize n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [reverseCostBySize, Nat.mul_add, ih]
    exact triangularStep n


theorem reverseCostBySize_eq_div (n : Nat) :
    reverseCostBySize n = n * (n + 1) / 2 := by
  rw [← reverseCostBySize_formula n]
  omega

theorem reverseSlowCost_formula {α : Type} (xs : List α) :
    reverseSlowCost xs =
      xs.length * (xs.length + 1) / 2 := by
  rw [reverseSlowCost_eq_bySize, reverseCostBySize_eq_div]


end AlgorithmCost
