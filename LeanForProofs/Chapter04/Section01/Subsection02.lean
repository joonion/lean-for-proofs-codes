/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check 3          -- 3 : Nat
#check 2 + 3      -- 2 + 3 : Nat
#check true       -- Bool.true : Bool
#check "Lean"     -- "Lean" : String
#check [1, 2, 3]  -- [1, 2, 3] : List Nat


#check Nat.succ                -- Nat.succ (n : Nat) : Nat
#check (fun n : Nat => n + 1)  -- fun n => n + 1 : Nat → Nat
#check Nat.add                 -- Nat.add : Nat → Nat → Nat


#check Nat        -- Nat : Type
#check Bool       -- Bool : Type
#check String     -- String : Type
#check Nat → Nat  -- Nat → Nat : Type
#check List Nat   -- List Nat : Type


-- 연습문제 4.1.1 · 항의 타입 확인하기
#check 42
#check 2 * 3 + 1
#check false
#check [true, false]
#check Nat.succ
#check (fun x : Nat => x * x)
#check Nat
#check Bool → Nat
