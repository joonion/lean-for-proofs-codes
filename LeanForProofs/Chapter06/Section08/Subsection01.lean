/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter06.Section05.Subsection01


#check (3 < 5)        -- 3 < 5 : Prop
#eval decide (3 < 5)  -- true
example : 3 < 5 := by decide


#check True      -- True : Prop
#check False     -- False : Prop
#check true      -- Bool.true : Bool
#check false     -- Bool.false : Bool
#check (3 = 5)   -- 3 = 5 : Prop
#check (3 == 5)  -- 3 == 5 : Bool
#eval (3 == 5)   -- false


#check Positive 3    -- Positive 3 : Prop
#check Positive 0    -- Positive 0 : Prop
#check isPositive 3  -- isPositive 3 : Bool
#eval isPositive 3   -- true
#eval isPositive 0   -- false


#check (true : Prop)   -- true = true : Prop
#check (3 < 5 : Bool)  -- decide (3 < 5) : Bool
#eval (3 < 5 : Bool)   -- true


-- 연습문제 6.8.1 · 명제와 계산 결과 구분하기
#check (5 = 5)
#check (5 == 5)
#check (3 < 7)
#check (decide (3 < 7))
#check (True ∧ False)
#check (true && false)
