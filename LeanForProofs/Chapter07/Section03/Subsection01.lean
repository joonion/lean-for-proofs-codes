/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def doubleRec : Nat → Nat
  | 0 => 0
  | n + 1 => doubleRec n + 2

#eval doubleRec 0  -- 0
#eval doubleRec 3  -- 6
#eval doubleRec 5  -- 10


theorem doubleRecEq (n : Nat) :
    doubleRec n = 2 * n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [doubleRec, Nat.mul_succ, ih]


-- 연습문제 7.3.1 · 자연수의 세 배
def tripleRec : Nat → Nat
  | 0 => 0
  | n + 1 => tripleRec n + 3


theorem tripleRecEq (n : Nat) :
    tripleRec n = 3 * n := by
  sorry
