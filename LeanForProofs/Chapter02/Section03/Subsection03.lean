/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check (3 == 4)  -- 3 == 4 : Bool
#check (3 = 4)   -- 3 = 4 : Prop
#check (3 != 4)  -- 3 != 4 : Bool
#check (3 ≠ 4)   -- 3 ≠ 4 : Prop


#eval (3 == 4)        -- false
#eval decide (3 = 4)  -- false
#eval decide (3 < 4)  -- true
