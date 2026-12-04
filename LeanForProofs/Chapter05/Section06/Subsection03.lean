/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

theorem myAddZero (a : Nat) : a + 0 = a :=
  rfl

theorem myAddSucc (a b : Nat) :
    a + Nat.succ b = Nat.succ (a + b) :=
  rfl


theorem myZeroAdd (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [myAddSucc]
    rw [ih]


example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      0 + Nat.succ k = Nat.succ (0 + k) := rfl
      _ = Nat.succ k := by rw [ih]


example (n : Nat) : 0 + n = n :=
  Nat.rec (motive := fun k => 0 + k = k)
    rfl (fun k (ih : 0 + k = k) => congrArg Nat.succ ih) n


-- 연습문제 5.6.3 · 자연수에 관한 기본 성질 증명하기
example (n : Nat) : n + 1 = 1 + n := by
  sorry
