/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check 12 * 12 = 144          -- 12 * 12 = 144 : Prop
#eval decide (12 * 12 = 144)  -- true
#eval decide (12 * 12 = 145)  -- false


#check Decidable  -- Decidable (p : Prop) : Type
#check (inferInstance : Decidable (12 * 12 = 144))
#print Decidable


example : 12 * 12 = 144 := by
  decide

example : 100 % 7 = 2 := by
  decide


#check @of_decide_eq_true

example : 12 * 12 = 144 :=
  of_decide_eq_true rfl


example : 2 + 3 = 5 := rfl
example : 2 + 3 = 5 := by decide
example : 17 ≠ 18 := by decide


-- 연습문제 5.7.5 · 결정 절차를 이용하여 증명하기
example : 31 % 6 = 1 := by
  sorry

example : 31 % 6 ≠ 2 := by
  sorry
