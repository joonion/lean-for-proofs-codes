/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section06.Subsection04


namespace AlgorithmCost


def descendingList : Nat → List Nat
  | 0 => []
  | n + 1 => n :: descendingList n

theorem descendingList_length (n : Nat) :
    (descendingList n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [descendingList, ih]

theorem lt_of_mem_descendingList (n y : Nat) :
    y ∈ descendingList n → y < n := by
  induction n with
  | zero => simp [descendingList]
  | succ n ih =>
    intro h
    rcases List.mem_cons.mp h with he | ht
    · rw [he]
      exact Nat.lt_succ_self n
    · exact Nat.lt_trans (ih ht) (Nat.lt_succ_self n)

theorem insertCost_eq_length_of_all_lt
    (x : Nat) (xs : List Nat)
    (h : ∀ y ∈ xs, y < x) :
    insertCost x xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    have hn : ¬ x ≤ y :=
      Nat.not_le_of_gt (h y List.mem_cons_self)
    have ht : ∀ z ∈ ys, z < x := by
      intro z hz
      exact h z (List.mem_cons_of_mem y hz)
    simp [insertCost, hn, ih ht]

#eval descendingList 5  -- [4, 3, 2, 1, 0]


theorem insertionSortCost_descending (n : Nat) :
    insertionSortCost (descendingList n) =
      insertionSortBound n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h :
        ∀ y ∈ insertionSort (descendingList n), y < n := by
      intro y hy
      have hp := insertionSort_perm (descendingList n)
      have hm := hp.mem_iff.mp hy
      exact lt_of_mem_descendingList n y hm
    rw [descendingList, insertionSortCost, ih,
      insertCost_eq_length_of_all_lt n _ h,
      insertionSort_length, descendingList_length,
      insertionSortBound]


def insertionSortWorstCost (n : Nat) : Nat :=
  insertionSortBound n

theorem insertionSortWorstCost_isMaximum (n : Nat) :
    (∀ xs : List Nat, xs.length = n →
      insertionSortCost xs ≤ insertionSortWorstCost n) ∧
    (∃ xs : List Nat, xs.length = n ∧
      insertionSortCost xs = insertionSortWorstCost n) := by
  constructor
  · intro xs h
    rw [insertionSortWorstCost, ← h]
    exact insertionSortCost_le_bound xs
  · exact ⟨descendingList n, descendingList_length n,
      insertionSortCost_descending n⟩


end AlgorithmCost
