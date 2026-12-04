/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section04.Subsection04
import LeanForProofs.Chapter09.Section05.Subsection03


namespace AlgorithmCost


theorem reverseCost_improved (n : Nat) :
    reverseFastCostBySize n ≤ reverseCostBySize n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    simp only [reverseFastCostBySize,
      reverseCostBySize] at ih ⊢
    omega


theorem reverse_optimization_verified
    {α : Type} (xs : List α) :
    reverseSlow xs = reverseFast xs ∧
      reverseFastCost xs ≤ reverseSlowCost xs := by
  constructor
  · exact (reverse_correct xs).symm
  · rw [reverseFastCost_eq_length,
      reverseSlowCost_eq_bySize]
    exact reverseCost_improved xs.length


end AlgorithmCost
