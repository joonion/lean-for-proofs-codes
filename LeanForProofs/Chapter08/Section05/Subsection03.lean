/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section05.Subsection01


theorem linearSearch_sound (target : Nat) (xs : List Nat) :
    linearSearch target xs = true → target ∈ xs := by
  induction xs with
  | nil => simp [linearSearch]
  | cons x xs ih =>
    intro h
    by_cases heq : x = target
    · exact List.mem_cons.mpr (Or.inl heq.symm)
    · have ht : linearSearch target xs = true := by
        simpa [linearSearch, heq] using h
      exact List.mem_cons_of_mem x (ih ht)
