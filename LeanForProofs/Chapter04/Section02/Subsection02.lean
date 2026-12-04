/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Type    -- Type : Type 1
#check Type 0  -- Type : Type 1
#check Type 1  -- Type 1 : Type 2
#check Type 2  -- Type 2 : Type 3
#check Type 3  -- Type 3 : Type 4


def T₀ : Type := Nat
def T₁ : Type 1 := Type


def T₂ : Type := Nat
#check T₂  -- T₂ : Type


#check List           -- List.{u} (α : Type u) : Type u
#check List Nat       -- List Nat : Type
#check List Type      -- List Type : Type 1
#check List (Type 1)  -- List (Type 1) : Type 2


-- 연습문제 4.2.1 · 유니버스 수준 확인하기
#check Nat
#check Nat → Bool
#check Type
#check Type 2
#check List Nat
#check List Type
#check List (Type 2)
