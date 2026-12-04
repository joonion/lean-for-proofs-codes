/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section03.Subsection02
import LeanForProofs.Chapter09.Section03.Subsection04
import LeanForProofs.Chapter09.Section04.Subsection03


namespace AlgorithmCost


theorem linearCost_bigO :
    BigO (fun n => 3 * n + 2) (fun n => n) := by
  unfold BigO
  refine ⟨5, by decide, 1, ?_⟩
  intro n hn
  change 3 * n + 2 ≤ 5 * n
  omega


theorem quadraticCost_bigO :
    BigO (fun n => 2 * (n * n) + 3 * n + 1)
      (fun n => n * n) := by
  unfold BigO
  refine ⟨6, by decide, 1, ?_⟩
  intro n hn
  change 2 * (n * n) + 3 * n + 1 ≤ 6 * (n * n)
  have h : n ≤ n * n := by
    simpa only [Nat.mul_one] using Nat.mul_le_mul_left n hn
  have h₁ : 1 ≤ n * n := Nat.le_trans hn h
  omega


def linearSearchWorstCost (n : Nat) : Nat :=
  linearSearchCost 1 (List.replicate n 0)

theorem linearSearchWorstCost_eq (n : Nat) :
    linearSearchWorstCost n = n :=
  linearSearchCost_worst n

theorem linearSearch_bigO :
    BigO linearSearchWorstCost (fun n => n) := by
  unfold BigO
  refine ⟨1, by decide, 0, ?_⟩
  intro n _
  simp [linearSearchWorstCost_eq]


theorem reverseSlow_bigO :
    BigO reverseCostBySize (fun n => n * n) := by
  unfold BigO
  refine ⟨1, by decide, 1, ?_⟩
  intro n hn
  change reverseCostBySize n ≤ 1 * (n * n)
  have h : n ≤ n * n := by
    simpa only [Nat.mul_one] using Nat.mul_le_mul_left n hn
  have hf := reverseCostBySize_formula n
  rw [Nat.mul_add, Nat.mul_one] at hf
  omega


def BigOmega (f g : Nat → Nat) : Prop :=
  BigO g f

def BigTheta (f g : Nat → Nat) : Prop :=
  BigO f g ∧ BigOmega f g


end AlgorithmCost
