/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section06.Subsection03


theorem insertionSort_perm (xs : List Nat) :
    (insertionSort xs).Perm xs := by
  induction xs with
  | nil => exact List.Perm.nil
  | cons x xs ih =>
    rw [insertionSort]
    exact (insert_perm x (insertionSort xs)).trans
      (List.Perm.cons x ih)


#check List.Perm.length_eq
#check List.Perm.mem_iff
