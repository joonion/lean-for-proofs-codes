/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section02.Subsection02


open Chapter08Correctness


theorem functions_eq {α β : Type} (f g : α → β)
    (h : ∀ x, f x = g x) : f = g := by
  funext x
  exact h x

example : triangular = triangularSpec :=
  functions_eq triangular triangularSpec triangular_correct


-- 연습문제 8.4.1 · 두 자연수 덧셈 함수의 동등성
def addByRecursion (a : Nat) : Nat → Nat
  | 0 => a
  | n + 1 => Nat.succ (addByRecursion a n)


-- 연습문제 8.4.2 · 두 최댓값 구현의 동등성
def maxFromRight (a b : Nat) : Nat :=
  if b ≤ a then a else b
