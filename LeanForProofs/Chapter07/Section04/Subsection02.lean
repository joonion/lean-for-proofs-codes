/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter07StructuralLists


inductive List (α : Type u) where
  | nil : List α
  | cons : α → List α → List α


end Chapter07StructuralLists


theorem appendNil {α : Type} (xs : List α) :
    xs ++ [] = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.cons_append, ih]


theorem appendLength {α : Type} (xs ys : List α) :
    (xs ++ ys).length = xs.length + ys.length := by
  induction xs with
  | nil =>
    simp only [List.nil_append, List.length_nil,
      Nat.zero_add]
  | cons x xs ih =>
    simp only [List.cons_append, List.length_cons, ih]
    exact Nat.add_right_comm xs.length ys.length 1


def revRec {α : Type} : List α → List α
  | [] => []
  | x :: xs => revRec xs ++ [x]

#eval revRec [1, 2, 3, 4]  -- [4, 3, 2, 1]


theorem reverseLength {α : Type} (xs : List α) :
    (revRec xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [revRec, appendLength, ih,
      List.length_cons, List.length_nil]


-- 연습문제 7.4.2 · 리스트 연결의 결합법칙
theorem appendAssoc {α : Type} (xs ys zs : List α) :
    (xs ++ ys) ++ zs = xs ++ (ys ++ zs) := by
  sorry


-- 연습문제 7.4.3 · 리스트 역순의 두 번 적용
theorem reverseAppend {α : Type} (xs ys : List α) :
    revRec (xs ++ ys) = revRec ys ++ revRec xs := by
  sorry

theorem reverseReverse {α : Type} (xs : List α) :
    revRec (revRec xs) = xs := by
  sorry
