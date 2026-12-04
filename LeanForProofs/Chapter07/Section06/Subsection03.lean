/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib (n + 1) + fib n

#eval fib 0  -- 0
#eval fib 1  -- 1
#eval fib 5  -- 5
#eval fib 8  -- 21


theorem fibUpperBound (n : Nat) :
    fib n ≤ 2 ^ n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ k =>
        have h₀ : fib k ≤ 2 ^ k :=
          ih k (by omega)
        have h₁ : fib (k + 1) ≤ 2 ^ (k + 1) :=
          ih (k + 1) (by omega)
        have hpow : 2 ^ k ≤ 2 ^ (k + 1) := by
          rw [Nat.pow_succ 2 k]
          omega
        calc
          fib (k + 2) = fib (k + 1) + fib k := by
            rw [fib]
          _ ≤ 2 ^ (k + 1) + 2 ^ k :=
            Nat.add_le_add h₁ h₀
          _ ≤ 2 ^ (k + 1) + 2 ^ (k + 1) :=
            Nat.add_le_add_left hpow _
          _ = 2 ^ (k + 2) := by
            rw [Nat.pow_succ 2 (k + 1)]
            omega


-- 연습문제 7.6.2 · 피보나치 수의 양수 성질
theorem fibPos (n : Nat) :
    0 < n → 0 < fib n := by
  sorry


-- 연습문제 7.6.3 · 절반 크기의 문제에 대한 귀납 증명
theorem halfInduction (P : Nat → Prop)
    (h₀ : P 0)
    (hstep : ∀ n : Nat, 0 < n → P (n / 2) → P n)
    (n : Nat) : P n := by
  sorry
