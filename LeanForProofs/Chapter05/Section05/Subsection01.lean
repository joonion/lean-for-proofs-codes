/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b c d : Nat)
    (h₁ : a = b) (h₂ : b = c) (h₃ : c = d) : a = d :=
  Eq.trans (Eq.trans h₁ h₂) h₃


-- 연습문제 5.5.1 · 등식의 연쇄 구성하기
example (p q r s : Nat)
    (h₁ : p = q + 1) (h₂ : q + 1 = r) (h₃ : r = s) :
    p = s :=
  sorry
