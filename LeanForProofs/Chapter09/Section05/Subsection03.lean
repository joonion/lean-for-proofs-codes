/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section04.Subsection04
import LeanForProofs.Chapter09.Section05.Subsection02


namespace AlgorithmCost


theorem reverseSlow_bigOmega :
    BigOmega reverseCostBySize (fun n => n * n) := by
  unfold BigOmega BigO
  refine ⟨2, by decide, 0, ?_⟩
  intro n _
  change n * n ≤ 2 * reverseCostBySize n
  have h := reverseCostBySize_formula n
  rw [Nat.mul_add, Nat.mul_one] at h
  omega

theorem reverseSlow_bigTheta :
    BigTheta reverseCostBySize (fun n => n * n) :=
  ⟨reverseSlow_bigO, reverseSlow_bigOmega⟩


theorem reverseFast_bigO :
    BigO reverseFastCostBySize (fun n => n) := by
  unfold BigO
  refine ⟨1, by decide, 0, ?_⟩
  intro n _
  simp [reverseFastCostBySize]

theorem reverseFast_bigOmega :
    BigOmega reverseFastCostBySize (fun n => n) := by
  unfold BigOmega BigO
  refine ⟨1, by decide, 0, ?_⟩
  intro n _
  simp [reverseFastCostBySize]

theorem reverseFast_bigTheta :
    BigTheta reverseFastCostBySize (fun n => n) :=
  ⟨reverseFast_bigO, reverseFast_bigOmega⟩


-- 연습문제 9.5.1 · 증가율이 같은 두 비용 함수 비교하기
def costA (n : Nat) : Nat :=
  5 * n + 3

def costB (n : Nat) : Nat :=
  2 * n + 1


end AlgorithmCost
