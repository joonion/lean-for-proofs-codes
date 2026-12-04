/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

theorem myAddAssoc (a b c : Nat) :
    (a + b) + c = a + (b + c) := by
  induction c with
  | zero => rfl
  | succ k ih =>
    change Nat.succ ((a + b) + k) = Nat.succ (a + (b + k))
    exact congrArg Nat.succ ih


-- 연습문제 5.6.4 · 귀납 대상 선택하기
example (a b : Nat) : a + (0 + b) = a + b := by
  sorry
