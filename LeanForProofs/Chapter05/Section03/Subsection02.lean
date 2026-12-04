/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Eq.symm
#check @Eq.symm


example (a b : Nat) (h : a = b) : b = a :=
  Eq.symm h

example (a b : Nat) (h : a = b) : b = a := by
  exact Eq.symm h


example (a b : Nat) (h : a = b) : b = a :=
  h.symm

example (n : Nat) : n = 0 + n :=
  Eq.symm (Nat.zero_add n)


-- 연습문제 5.3.2 · 등식의 방향 바꾸기
example (p q : Bool) (h : p = q) : q = p :=
  sorry
