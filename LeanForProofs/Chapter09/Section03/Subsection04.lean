/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section03.Subsection03


namespace AlgorithmCost


theorem linearSearchCost_ge_one
    (target x : Nat) (xs : List Nat) :
    1 ≤ linearSearchCost target (x :: xs) := by
  by_cases h : x = target <;> simp [linearSearchCost, h]

theorem linearSearchCost_best
    (target : Nat) (xs : List Nat) :
    linearSearchCost target (target :: xs) = 1 := by
  simp [linearSearchCost]


theorem linearSearchCost_replicate_of_ne
    (target x : Nat) (h : x ≠ target) (n : Nat) :
    linearSearchCost target (List.replicate n x) = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [List.replicate_succ, linearSearchCost, h, ih]

theorem linearSearchCost_worst (n : Nat) :
    linearSearchCost 1 (List.replicate n 0) = n :=
  linearSearchCost_replicate_of_ne 1 0 (by decide) n

#eval linearSearchCost 1 (List.replicate 5 0)  -- 5


theorem linearSearchCost_attains_worst (target n : Nat) :
    ∃ xs : List Nat,
      xs.length = n ∧ linearSearchCost target xs = n := by
  refine ⟨List.replicate n (target + 1), ?_, ?_⟩
  · exact List.length_replicate
  · exact linearSearchCost_replicate_of_ne
      target (target + 1) (Nat.succ_ne_self target) n


end AlgorithmCost
