/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section03.Subsection04
import LeanForProofs.Chapter08.Section04.Subsection03


theorem reverse_correct {α : Type} (xs : List α) :
    reverseFast xs = reverseSlow xs := by
  unfold reverseFast
  rw [reverseAux_correct, List.append_nil]


theorem reverseSlow_eq_reverse {α : Type} (xs : List α) :
    reverseSlow xs = xs.reverse := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [reverseSlow, List.reverse_cons, ih]

theorem reverseFast_eq_reverse {α : Type} (xs : List α) :
    reverseFast xs = xs.reverse := by
  calc
    reverseFast xs = reverseSlow xs := reverse_correct xs
    _ = xs.reverse := reverseSlow_eq_reverse xs


theorem correct_of_equiv {α β : Type}
    (f g : α → β) (pre : α → Prop)
    (post : α → β → Prop) (hf : Correct f pre post)
    (heq : ∀ x, pre x → g x = f x) :
    Correct g pre post := by
  intro x hx
  rw [heq x hx]
  exact hf x hx


-- 연습문제 8.4.5 · 리스트 연결 함수의 동등성
def appendRec {α : Type} : List α → List α → List α
  | [], ys => ys
  | x :: xs, ys => x :: appendRec xs ys
