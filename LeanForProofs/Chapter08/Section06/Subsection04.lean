/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section06.Subsection03


theorem insertionSort_sorted (xs : List Nat) :
    Sorted (insertionSort xs) := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    rw [insertionSort]
    exact insert_sorted x (insertionSort xs) ih
