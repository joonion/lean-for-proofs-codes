/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter05.Section06.Subsection03


theorem mySuccAdd (a b : Nat) :
    Nat.succ a + b = Nat.succ (a + b) := by
  induction b with
  | zero => rfl
  | succ k ih =>
    change Nat.succ (Nat.succ a + k) =
      Nat.succ (Nat.succ (a + k))
    exact congrArg Nat.succ ih


theorem myAddComm (a b : Nat) : a + b = b + a := by
  induction b with
  | zero =>
    calc
      a + 0 = a := myAddZero a
      _ = 0 + a := Eq.symm (myZeroAdd a)
  | succ k ih =>
    calc
      a + Nat.succ k = Nat.succ (a + k) := myAddSucc a k
      _ = Nat.succ (k + a) := congrArg Nat.succ ih
      _ = Nat.succ k + a := Eq.symm (mySuccAdd k a)


example (a b : Nat) : a + b = b + a := by
  induction b with
  | zero => rw [myAddZero, myZeroAdd]
  | succ k ih => rw [myAddSucc, mySuccAdd, ih]


-- 연습문제 5.6.5 · 자연수 곱셈의 기본 성질 증명하기
example (n : Nat) : 1 * n = n := by
  sorry


-- 연습문제 5.6.6 · 보조 정리를 이용한 귀납적 증명
example (a b c : Nat) : a + (b + c) = b + (a + c) := by
  sorry
