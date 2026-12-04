/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section06.Subsection04
import LeanForProofs.Chapter08.Section06.Subsection05


theorem insertionSort_correct (xs : List Nat) :
    SortSpec xs (insertionSort xs) := by
  unfold SortSpec
  constructor
  · exact insertionSort_sorted xs
  · exact (insertionSort_perm xs).symm

#print axioms insertionSort_correct
