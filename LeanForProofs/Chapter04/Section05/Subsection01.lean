/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check (3 < 10)  -- 3 < 10 : Prop
#check (10 < 3)  -- 10 < 3 : Prop


#eval (2 + 3 == 5)        -- true
#eval decide (2 + 3 = 5)  -- true
#eval (2 + 3 == 6)        -- false
#eval decide (2 + 3 = 6)  -- false


def IsEven (n : Nat) : Prop :=
  n % 2 = 0

#check IsEven    -- IsEven (n : Nat) : Prop
#check IsEven 4  -- IsEven 4 : Prop
#check IsEven 5  -- IsEven 5 : Prop


-- 연습문제 4.5.1 · 명제와 불리언 값 구분하기
#check true
#check True
#check false
#check False
#check (3 + 4 = 7)
#check (3 + 4 == 7)
#check (decide (3 < 5))
#check (fun n : Nat => n % 2 = 0)
