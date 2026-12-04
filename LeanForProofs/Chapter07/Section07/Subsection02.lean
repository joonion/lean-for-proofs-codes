/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section06.Subsection03


theorem fibUpperBoundFun (n : Nat) :
    fib n ≤ 2 ^ n := by
  fun_induction fib n with
  | case1 => decide
  | case2 => decide
  | case3 k ih₁ ih₀ =>
    have hpow : 2 ^ k ≤ 2 ^ (k + 1) := by
      rw [Nat.pow_succ 2 k]
      omega
    calc
      fib (k + 1) + fib k ≤ 2 ^ (k + 1) + 2 ^ k :=
        Nat.add_le_add ih₁ ih₀
      _ ≤ 2 ^ (k + 1) + 2 ^ (k + 1) :=
        Nat.add_le_add_left hpow _
      _ = 2 ^ (k + 2) := by
        rw [Nat.pow_succ 2 (k + 1)]
        omega


#check fib.induct_unfolding

example (n : Nat) : fib n ≤ 2 ^ n := by
  induction n using fib.induct
  all_goals exact fibUpperBoundFun _


-- 연습문제 7.7.1 · 피보나치 함수의 양수 성질
theorem fibPosFun (n : Nat) :
    0 < n → 0 < fib n := by
  fun_induction fib n
  all_goals sorry
