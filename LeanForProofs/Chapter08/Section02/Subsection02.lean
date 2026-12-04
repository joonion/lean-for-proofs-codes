/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section03.Subsection03
import LeanForProofs.Chapter08.Section01.Subsection01


open Chapter08Correctness


def triangularSpec (n : Nat) : Nat :=
  n * (n + 1) / 2

theorem triangular_correct (n : Nat) :
    triangular n = triangularSpec n := by
  unfold triangularSpec
  rw [← triangularFormula n]
  rw [Nat.mul_div_cancel_left _ (by decide : 0 < 2)]


theorem maxOfTwo_eq_max (a b : Nat) :
    maxOfTwo a b = max a b := by
  rw [Nat.max_def]
  rfl


-- 연습문제 8.2.2 · 자연수 제곱합의 함수적 명세
namespace Chapter08Correctness


def sumSquares : Nat → Nat
  | 0 => 0
  | n + 1 => sumSquares n + (n + 1) ^ 2


end Chapter08Correctness
