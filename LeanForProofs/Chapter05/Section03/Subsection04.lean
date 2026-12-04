/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check congrArg
#check @congrArg


example (a b : Nat) (h : a = b) :
    Nat.succ a = Nat.succ b :=
  congrArg Nat.succ h


example (a b : Nat) (h : a = b) : a + 3 = b + 3 :=
  congrArg (fun x => x + 3) h

example (a b : Nat) (h : a = b) : a * a = b * b :=
  congrArg (fun x => x * x) h


example {α β : Type} (f : α → β) (a b : α)
    (h : a = b) : f a = f b :=
  congrArg f h


-- 연습문제 5.3.5 · 함수 적용에 관한 등식 증명하기
example (p q : Nat) (h : p = q) :
    p * p + 2 = q * q + 2 :=
  sorry
