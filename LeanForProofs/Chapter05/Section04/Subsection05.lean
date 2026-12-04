/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter05.Section02.Subsection04


#check Nat.add_zero  -- Nat.add_zero (n : Nat) : n + 0 = n
#check Nat.zero_add  -- Nat.zero_add (n : Nat) : 0 + n = n
#check Nat.add_comm
#check Nat.add_assoc
#check Nat.mul_comm
#check Nat.mul_assoc
#check Nat.mul_add
#check Nat.add_mul


example (n : Nat) : 0 + n = n := by
  rw [Nat.zero_add n]

example (n : Nat) : 0 + n = n := by
  rw [Nat.zero_add]


example (a b c : Nat) : a + (b + c) = a + (c + b) := by
  rw [Nat.add_comm b c]


example (a b c : Nat) : a + b + c = a + c + b := by
  rw [Nat.add_assoc]
  rw [Nat.add_comm b c]
  rw [← Nat.add_assoc]


example (a b c : Nat) : a + b + c = a + c + b := by
  rw [Nat.add_assoc, Nat.add_comm b c, ← Nat.add_assoc]


example (n : Nat) : doubleNat n = n + n := by
  change n + n = n + n
  rfl

example (a b : Nat) : a + b = b + a := by
  rw [Nat.add_comm a b]


-- 연습문제 5.4.6 · 재작성할 식 지정하기
example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  sorry


-- 연습문제 5.4.7 · 자연수의 연산 법칙 활용하기
example (a b c : Nat) : (a + b) * c = c * a + c * b := by
  sorry
