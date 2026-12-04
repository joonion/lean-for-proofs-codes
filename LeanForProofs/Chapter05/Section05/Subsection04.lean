/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

theorem addSwapRight (a b c : Nat) :
    a + b + c = a + c + b := by
  calc
    a + b + c = a + (b + c) := by
      rw [Nat.add_assoc]
    _ = a + (c + b) := by
      rw [Nat.add_comm b c]
    _ = a + c + b := by
      rw [Nat.add_assoc]

#check addSwapRight


theorem addSwapMiddle (a b c d : Nat) :
    a + b + c + d = a + c + b + d :=
  congrArg (fun x => x + d) (addSwapRight a b c)

example (a b c d : Nat) :
    a + b + c + d = a + c + b + d := by
  rw [addSwapRight a b c]


example (a b c : Nat) (h₁ : a = b) (h₂ : c = b) :
    a + 1 = c + 1 := by
  have h₃ : b = c := Eq.symm h₂
  calc
    a + 1 = b + 1 := by rw [h₁]
    _ = c + 1 := by rw [h₃]


-- 연습문제 5.5.5 · 보조 정리 정의하기
theorem mulSwapRight (a b c : Nat) :
    a * b * c = a * c * b := by
  sorry

example (a b c d : Nat) :
    a * b * c * d = a * c * b * d := by
  sorry


-- 연습문제 5.5.6 · 단계적 증명 설계하기
example (a b c d : Nat) :
    (a + b) * (c + d) = a * c + a * d + b * c + b * d := by
  sorry
