/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter02.Section06.Subsection05


#eval factorial 0  -- 1
#eval factorial 4  -- 24
#check ∀ n : Nat, 0 < factorial n


#check Nat.zero_lt_succ
#check Nat.mul_pos


theorem factorialPos (n : Nat) : 0 < factorial n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [factorial]
    exact Nat.mul_pos (Nat.zero_lt_succ n) ih


-- 연습문제 7.3.2 · 2의 거듭제곱
def powerTwo : Nat → Nat
  | 0 => 1
  | n + 1 => 2 * powerTwo n


theorem powerTwoPos (n : Nat) : 0 < powerTwo n := by
  sorry
