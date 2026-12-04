/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section01.Subsection01


def WeakMaxSpec (a b r : Nat) : Prop :=
  a ≤ r ∧ b ≤ r

theorem maxCandidate_correct (a b : Nat) :
    WeakMaxSpec a b (maxCandidate a b) := by
  unfold WeakMaxSpec maxCandidate
  omega


-- 연습문제 8.2.6 · 정렬 프로그램의 불충분한 명세
def WeakSortSpec (_ ys : List Nat) : Prop :=
  ys.Pairwise (· ≤ ·)

def badSort (_ : List Nat) : List Nat :=
  []
