/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section03.Subsection02


def divMod (a b : Nat) : Nat × Nat :=
  (a / b, a % b)

theorem divMod_correct (a b : Nat)
    (h : DivPre a b) :
    DivPost a b (divMod a b).1 (divMod a b).2 := by
  unfold DivPre at h
  unfold DivPost divMod
  constructor
  · exact (Nat.div_add_mod a b).symm
  · exact Nat.mod_lt a (Nat.pos_of_ne_zero h)


def subtract (a b : Nat) : Nat :=
  a - b

def SubPre (a b : Nat) : Prop :=
  b ≤ a

def SubPost (a b r : Nat) : Prop :=
  r + b = a

#eval subtract 7 3  -- 4
#eval subtract 3 7  -- 0

theorem subtract_correct (a b : Nat)
    (h : SubPre a b) :
    SubPost a b (subtract a b) := by
  unfold SubPre at h
  unfold SubPost subtract
  exact Nat.sub_add_cancel h


-- 연습문제 8.3.4 · 짝수의 절반을 구하는 함수
def half (n : Nat) : Nat :=
  n / 2


-- 연습문제 8.3.5 · 리스트의 첫 번째 원소 명세
def firstOrZero : List Nat → Nat
  | [] => 0
  | x :: _ => x


-- 연습문제 8.3.6 · 사전조건의 강도와 보장 범위
example (n : Nat) (h : False) : n + 1 = n := by
  exact False.elim h
