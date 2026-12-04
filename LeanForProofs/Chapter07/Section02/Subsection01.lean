/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (n : Nat) : n + 0 = n := by
  rfl


theorem zeroAdd (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ, ih]


-- 연습문제 7.2.1 · 귀납 증명의 문법
example (n : Nat) : 0 + n = n := by
  induction n
  case zero =>
    sorry
  case succ n ih =>
    sorry
