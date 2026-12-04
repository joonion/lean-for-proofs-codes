/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b c : Nat) (h₁ : a = b) (h₂ : c = b) :
    a + 1 = c + 1 :=
  congrArg (fun x => x + 1)
    (Eq.trans h₁ (Eq.symm h₂))

example (a b c : Nat) (h₁ : a = b) (h₂ : c = b) :
    a + 1 = c + 1 := by
  exact congrArg (fun x => x + 1)
    (Eq.trans h₁ (Eq.symm h₂))


-- 연습문제 5.3.6 · 등식의 기본 성질을 결합하여 증명하기
example (a b c : Nat)
    (h₁ : b = a) (h₂ : b = c) :
    a * a + 1 = c * c + 1 := by
  sorry
