/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check (∀ n : Nat, n + 0 = n)
#check (∀ n : Nat, n = n)  -- ∀ (n : Nat), n = n : Prop
#check (∀ n : Nat, n > 0)  -- ∀ (n : Nat), n > 0 : Prop


section
variable (α : Type) (P : α → Prop)

#check (∀ x : α, P x)   -- ∀ (x : α), P x : Prop
#check ((x : α) → P x)  -- ∀ (x : α), P x : Prop
end


-- 연습문제 6.5.1 · 술어와 전칭 명제의 표현
def LessThanTen (n : Nat) : Prop := sorry
