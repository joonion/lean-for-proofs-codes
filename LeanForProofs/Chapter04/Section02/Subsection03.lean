/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Prop    -- Prop : Type
#check Sort 0  -- Prop : Type
#check Sort 1  -- Type : Type 1
#check Sort 2  -- Type 1 : Type 2
#check Sort 3  -- Type 2 : Type 3


#check Bool         -- Bool : Type
#check Nat          -- Nat : Type
#check True         -- True : Prop
#check False        -- False : Prop
#check (2 + 3 = 5)  -- 2 + 3 = 5 : Prop
#check (2 + 3 = 6)  -- 2 + 3 = 6 : Prop


#check true          -- Bool.true : Bool
#check True          -- True : Prop
#check (2 + 3 == 5)  -- 2 + 3 == 5 : Bool
#check (2 + 3 = 5)   -- 2 + 3 = 5 : Prop


#check List  -- List.{u} (α : Type u) : Type u
#check id    -- id.{u} {α : Sort u} (a : α) : α


-- 연습문제 4.2.2 · Sort, Type, Prop의 관계 읽기
#check Sort 0
#check Sort 1
#check Sort 2
#check Prop
#check True
#check False
#check Bool
#check true
#check (3 = 5)
#check (3 == 5)
