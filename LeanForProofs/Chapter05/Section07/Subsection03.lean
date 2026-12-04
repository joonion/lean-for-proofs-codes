/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter05.Section02.Subsection04


example (a b : Nat) (h : a = b) : 0 + a = b + 0 := by
  simp [h]


example (n : Nat) : 0 + doubleNat n = n + n := by
  simp [doubleNat]


example (a b : Nat) : (0 + a) * (b + 0) = a * b := by
  simp only [Nat.zero_add, Nat.add_zero]


example (a b : Nat) : (0 + a) * (b + 0) = a * b := by
  simp?


section
def addTwo (n : Nat) : Nat := n + 2

@[local simp] theorem addTwoEq (n : Nat) :
    addTwo n = n + 2 :=
  rfl

example (n : Nat) : 0 + addTwo n = n + 2 := by
  simp
end


-- 연습문제 5.7.3 · 단순화 규칙 지정하기
example (a b : Nat) : a * (b + 0) + 0 = a * b := by
  sorry
