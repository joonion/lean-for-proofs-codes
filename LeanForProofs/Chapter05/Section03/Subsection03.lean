/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Eq.trans
#check @Eq.trans


example (a b c : Nat) (h₁ : a = b) (h₂ : b = c) :
    a = c :=
  Eq.trans h₁ h₂

example (a b c : Nat) (h₁ : a = b) (h₂ : b = c) :
    a = c :=
  h₁.trans h₂


example (a b c : Nat) (h₁ : a = b) (h₂ : c = b) :
    a = c :=
  Eq.trans h₁ (Eq.symm h₂)


example (n : Nat) : 0 + (n + 0) = n :=
  Eq.trans (Nat.zero_add (n + 0)) (Nat.add_zero n)


-- 연습문제 5.3.3 · 여러 등식 연결하기
example (a b c d : Nat)
    (h₁ : a = b) (h₂ : b = c) (h₃ : c = d) : a = d :=
  sorry
