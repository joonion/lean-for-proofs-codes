/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check @Eq.subst


example (a b c : Nat) (f : Nat → Nat)
    (h₁ : a = b) (h₂ : f a = c) : f b = c :=
  Eq.subst (motive := fun x => f x = c) h₁ h₂


-- 연습문제 5.4.1 · 등식과 대입의 원리 이해하기
example (p q k : Nat) (h : p = q) (hp : p * 2 = k) :
    q * 2 = k :=
  sorry
