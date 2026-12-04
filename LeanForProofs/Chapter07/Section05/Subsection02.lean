/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section05.Subsection01


-- 연습문제 7.5.1 · 귀납 가정의 분석
example (xs : List Nat) (acc : Nat) :
    sumAcc xs acc = acc + sumRec xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [sumAcc, sumRec]
    sorry
