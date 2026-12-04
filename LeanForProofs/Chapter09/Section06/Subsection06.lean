/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section04.Subsection04
import LeanForProofs.Chapter09.Section06.Subsection05


namespace AlgorithmCost


theorem insertionSort_bigO :
    BigO insertionSortWorstCost (fun n => n * n) := by
  unfold BigO
  refine ⟨1, by decide, 1, ?_⟩
  intro n _
  change insertionSortBound n ≤ 1 * (n * n)
  have h := Nat.mul_le_mul_left n (Nat.sub_le n 1)
  have hf := insertionSortBound_formula n
  omega

theorem insertionSort_bigOmega :
    BigOmega insertionSortWorstCost
      (fun n => n * n) := by
  unfold BigOmega BigO
  refine ⟨4, by decide, 2, ?_⟩
  intro n hn
  change n * n ≤ 4 * insertionSortBound n
  have h : n ≤ (n - 1) + (n - 1) := by omega
  have hm := Nat.mul_le_mul_left n h
  rw [Nat.mul_add] at hm
  have hf := insertionSortBound_formula n
  omega

theorem insertionSort_bigTheta :
    BigTheta insertionSortWorstCost (fun n => n * n) :=
  ⟨insertionSort_bigO, insertionSort_bigOmega⟩


-- 연습문제 9.6.3 · 삽입 정렬의 최선의 경우 복잡도
#eval [0, 1, 4].map
  (fun n => insertionSortCost (List.replicate n 0))


end AlgorithmCost
