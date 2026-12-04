/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section05.Subsection02
import LeanForProofs.Chapter08.Section05.Subsection03


theorem linearSearch_complete
    (target : Nat) (xs : List Nat) :
    target ∈ xs → linearSearch target xs = true := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    intro h
    by_cases heq : x = target
    · simp [linearSearch, heq]
    · have hm : target ∈ xs := by
        rcases List.mem_cons.mp h with hx | htail
        · exact False.elim (heq hx.symm)
        · exact htail
      simpa [linearSearch, heq] using ih hm


theorem linearSearch_correct
    (target : Nat) (xs : List Nat) :
    SearchSpec target xs (linearSearch target xs) := by
  unfold SearchSpec
  constructor
  · exact linearSearch_sound target xs
  · exact linearSearch_complete target xs


example (target : Nat) (xs : List Nat) :
    linearSearch target xs = true ↔ target ∈ xs := by
  induction xs with
  | nil => simp [linearSearch]
  | cons x xs ih =>
    by_cases h : x = target
    · simp [linearSearch, h]
    · simp [linearSearch, h, Ne.symm h, ih]


-- 연습문제 8.5.5 · 짝수 탐색의 정확성
def hasEven : List Nat → Bool
  | [] => false
  | x :: xs =>
    if x % 2 == 0 then true
    else hasEven xs


-- 연습문제 8.5.6 · 모든 원소의 짝수 여부 검사
def allEven : List Nat → Bool
  | [] => true
  | x :: xs =>
    if x % 2 == 0 then allEven xs
    else false


-- 연습문제 8.5.7 · 위치를 반환하는 선형 탐색
def findIndex (target : Nat) : List Nat → Option Nat
  | [] => none
  | x :: xs =>
    if x == target then some 0
    else
      match findIndex target xs with
      | none => none
      | some i => some (i + 1)
