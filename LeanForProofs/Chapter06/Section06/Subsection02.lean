/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example : ∃ n : Nat, n + 1 = 5 := Exists.intro 4 rfl
example : ∃ n : Nat, n + 1 = 5 := ⟨4, rfl⟩


example : ∃ n : Nat, n + 1 = 5 := by
  refine ⟨4, ?_⟩
  rfl

example : ∃ n : Nat, n + 1 = 5 := by
  exists 4


def EvenN (n : Nat) : Prop := ∃ k : Nat, n = 2 * k
def OddN (n : Nat) : Prop := ∃ k : Nat, n = 2 * k + 1

example : EvenN 6 := ⟨3, rfl⟩
example : OddN 7 := ⟨3, rfl⟩


-- 연습문제 6.6.2 · 존재의 증인을 이용한 증명
example : EvenN 12 := by
  sorry

example : OddN 15 := by
  sorry
