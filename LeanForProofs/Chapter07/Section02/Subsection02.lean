/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Nat.add_zero  -- Nat.add_zero (n : Nat) : n + 0 = n
#check Nat.add_succ


example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      0 + n.succ = (0 + n).succ := Nat.add_succ 0 n
      _ = n.succ := by rw [ih]


-- 연습문제 7.2.2 · 계산과 귀납 증명
example (n : Nat) : n + 0 = n := by
  sorry

example (n : Nat) : 0 + n = n := by
  sorry
