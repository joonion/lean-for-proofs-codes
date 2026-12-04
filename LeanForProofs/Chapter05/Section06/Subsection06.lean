/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check @List.rec


theorem myAppendNil {α : Type} (xs : List α) :
    xs ++ [] = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change x :: (xs ++ []) = x :: xs
    rw [ih]


-- 연습문제 5.6.7 · 리스트의 성질 증명하기
example {α : Type} (xs ys : List α) :
    (xs ++ []) ++ ys = xs ++ ys := by
  sorry


-- 연습문제 5.6.8 · 재귀자를 이용한 증명
example {α : Type} (xs ys : List α) :
    (xs ++ []) ++ ys = xs ++ ys := by
  let motive (zs : List α) : Prop :=
    (zs ++ []) ++ ys = zs ++ ys
  change motive xs
  refine List.rec (motive := motive) ?_ ?_ xs
  · sorry
  · intro x zs ih
    sorry
