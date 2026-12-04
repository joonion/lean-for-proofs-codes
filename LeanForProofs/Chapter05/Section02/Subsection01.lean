/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example : 2 + 3 = 5 := Eq.refl 5
example : 2 + 3 = 5 := rfl


example (n : Nat) : n = n := rfl
example (n : Nat) : n + 0 = n := rfl
example (n : Nat) : n + 1 = Nat.succ n := rfl
example (n : Nat) : (fun x => x) n = n := rfl


-- 연습문제 5.2.1 · 반사성에 의한 증명 작성하기
example : 4 * 3 = 12 :=
  sorry

example (n : Nat) : (fun x : Nat => x + 0) n = n :=
  sorry

example (n : Nat) : n + 2 = Nat.succ (Nat.succ n) :=
  sorry
