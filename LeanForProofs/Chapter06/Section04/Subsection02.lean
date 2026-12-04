/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (P : Prop)

#check (¬ P)  -- ¬P : Prop
#check Not P  -- ¬P : Prop
#print Not
end


example : ¬ False := fun h => h

example : ¬ False := by
  intro h
  exact h


example : 0 ≠ 1 := by
  intro h
  exact Nat.noConfusion h


example : 2 + 3 ≠ 6 := by
  intro h
  exact Nat.succ_ne_self 5 h.symm


example (P : Prop) (hp : P) (hnp : ¬ P) : False := hnp hp

example (P : Prop) (hp : P) (hnp : ¬ P) : False := by
  exact hnp hp


-- 연습문제 6.4.2 · 부정 명제의 증명
example (P : Prop) : ¬ (P ∧ ¬ P) := by
  sorry
