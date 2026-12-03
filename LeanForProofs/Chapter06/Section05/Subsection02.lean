/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check (∀ n : Nat, n + 0 = n)
#check (∀ n : Nat, n = n)
#check (∀ n : Nat, n > 0)


section
variable (α : Type) (P : α → Prop)

#check (∀ x : α, P x)
#check ((x : α) → P x)
end


-- 연습문제 6.5.1 · 술어와 전칭 명제의 표현
def LessThanTen (n : Nat) : Prop := sorry
