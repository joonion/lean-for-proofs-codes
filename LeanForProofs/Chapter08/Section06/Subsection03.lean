/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section06.Subsection01
import LeanForProofs.Chapter08.Section06.Subsection02


theorem insert_perm (x : Nat) (xs : List Nat) :
    (insertNat x xs).Perm (x :: xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    by_cases h : x ≤ y
    · rw [insertNat, ite_eq_left h]
    · rw [insertNat, ite_eq_right h]
      exact (List.Perm.cons y ih).trans
        (List.Perm.swap x y ys)


theorem insert_preserves_lowerBound
    (a x : Nat) (xs : List Nat)
    (hx : a ≤ x) (hxs : ∀ y, y ∈ xs → a ≤ y) :
    ∀ y, y ∈ insertNat x xs → a ≤ y := by
  intro y hy
  have hm : y ∈ x :: xs := (insert_perm x xs).mem_iff.mp hy
  rcases List.mem_cons.mp hm with hyx | hmem
  · rw [hyx]
    exact hx
  · exact hxs y hmem


#check List.pairwise_cons
#check List.Pairwise.cons


theorem insert_sorted
    (x : Nat) (xs : List Nat) (h : Sorted xs) :
    Sorted (insertNat x xs) := by
  induction xs with
  | nil => simp [insertNat, Sorted]
  | cons y ys ih =>
    rcases List.pairwise_cons.mp h with ⟨hhead, htail⟩
    by_cases hxy : x ≤ y
    · rw [insertNat, ite_eq_left hxy]
      apply List.Pairwise.cons _ h
      intro z hz
      rcases List.mem_cons.mp hz with heq | hmem
      · rw [heq]
        exact hxy
      · exact Nat.le_trans hxy (hhead z hmem)
    · rw [insertNat, ite_eq_right hxy]
      exact List.Pairwise.cons
        (insert_preserves_lowerBound y x ys
          (Nat.le_of_lt (Nat.lt_of_not_ge hxy)) hhead)
        (ih htail)
