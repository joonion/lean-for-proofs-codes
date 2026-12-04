/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section05.Subsection03
import LeanForProofs.Chapter08.Section04.Subsection02


#eval reverseAux [1, 2, 3] []      -- [3, 2, 1]
#eval reverseAux [1, 2, 3] [4]     -- [3, 2, 1, 4]
#eval reverseAux [1, 2, 3] [4, 5]  -- [3, 2, 1, 4, 5]
#eval reverseAux [] [4, 5]         -- [4, 5]


theorem reverseAux_correct {α : Type} (xs acc : List α) :
    reverseAux xs acc = reverseSlow xs ++ acc := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    calc
      reverseAux (x :: xs) acc
          = reverseAux xs (x :: acc) := by rw [reverseAux]
      _ = reverseSlow xs ++ (x :: acc) := ih (x :: acc)
      _ = reverseSlow xs ++ ([x] ++ acc) := rfl
      _ = (reverseSlow xs ++ [x]) ++ acc :=
        (List.append_assoc (reverseSlow xs) [x] acc).symm
      _ = reverseSlow (x :: xs) ++ acc := by
        rw [reverseSlow]


example {α : Type} (xs acc : List α) :
    reverseAux xs acc = reverseSlow xs ++ acc := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    simp [reverseAux, reverseSlow, ih, List.append_assoc]


-- 연습문제 8.4.4 · 누산기를 이용한 리스트의 원소 합
def sumSlow : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumSlow xs

def sumAux : List Nat → Nat → Nat
  | [], acc => acc
  | x :: xs, acc => sumAux xs (acc + x)

def sumFast (xs : List Nat) : Nat :=
  sumAux xs 0
