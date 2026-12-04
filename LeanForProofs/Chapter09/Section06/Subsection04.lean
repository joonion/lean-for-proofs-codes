/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section03.Subsection02
import LeanForProofs.Chapter09.Section06.Subsection03


namespace AlgorithmCost


def insertionSortBound : Nat → Nat
  | 0 => 0
  | n + 1 => insertionSortBound n + n

theorem insertionSort_length (xs : List Nat) :
    (insertionSort xs).length = xs.length :=
  (insertionSort_perm xs).length_eq

theorem insertionSortCost_le_bound (xs : List Nat) :
    insertionSortCost xs ≤
      insertionSortBound xs.length := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    have h := insertCost_le_length x (insertionSort xs)
    rw [insertionSort_length xs] at h
    rw [insertionSortCost, List.length_cons,
      insertionSortBound]
    exact Nat.add_le_add ih h


theorem insertionSortBound_succ (n : Nat) :
    insertionSortBound (n + 1) = reverseCostBySize n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change insertionSortBound (n + 1) + (n + 1) =
      reverseCostBySize n + (n + 1)
    rw [ih]

theorem insertionSortBound_formula (n : Nat) :
    2 * insertionSortBound n = n * (n - 1) := by
  cases n with
  | zero => rfl
  | succ n =>
    rw [insertionSortBound_succ]
    simpa [Nat.mul_comm] using reverseCostBySize_formula n

theorem insertionSortBound_eq_div (n : Nat) :
    insertionSortBound n = n * (n - 1) / 2 := by
  rw [← insertionSortBound_formula n]
  omega

theorem insertionSortCost_le_formula (xs : List Nat) :
    insertionSortCost xs ≤
      xs.length * (xs.length - 1) / 2 := by
  rw [← insertionSortBound_eq_div]
  exact insertionSortCost_le_bound xs


end AlgorithmCost
