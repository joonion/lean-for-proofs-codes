/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b c : Nat) (h₁ : a = b) (h₂ : c = b) :
    a + 1 = c + 1 := by
  have h₃ : b = c := Eq.symm h₂
  have h₄ : a = c := Eq.trans h₁ h₃
  exact congrArg (fun x => x + 1) h₄


example (a b c : Nat) (h₁ : a = b) (h₂ : c = b) :
    a + 1 = c + 1 := by
  have h₃ : a = c := by
    rw [h₁, h₂]
  exact congrArg (fun x => x + 1) h₃


example (n : Nat) : 0 + (n + n) = n + n := by
  let m := n + n
  have h : 0 + m = m := Nat.zero_add m
  exact h


-- 연습문제 5.5.4 · 중간 결과를 증명하고 활용하기
example (a b c : Nat) (h₁ : b = a) (h₂ : b = c) :
    a * 2 = c * 2 := by
  sorry
