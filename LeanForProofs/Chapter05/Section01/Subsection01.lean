/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check 2 + 3      -- 2 + 3 : Nat
#check 5          -- 5 : Nat
#check 2 + 3 = 5  -- 2 + 3 = 5 : Prop
#check 2 + 3 = 6  -- 2 + 3 = 6 : Prop


#check 2 + 3 == 5  -- 2 + 3 == 5 : Bool
#eval 2 + 3 == 5   -- true
#eval 2 + 3 == 6   -- false


-- 연습문제 5.1.1 · 식의 타입 구분하기
#check 3 + 4
#check 7
#check 3 + 4 = 7
#check 3 + 4 = 8
#check 3 + 4 == 8
