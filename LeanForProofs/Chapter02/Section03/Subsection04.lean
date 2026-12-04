/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#eval !true          -- false
#eval true && false  -- false
#eval true || false  -- true


#check (3 < 4 ∧ 4 < 5)  -- 3 < 4 ∧ 4 < 5 : Prop
#check (3 = 4 ∨ 4 = 4)  -- 3 = 4 ∨ 4 = 4 : Prop
#check (¬ (3 = 4))      -- ¬3 = 4 : Prop
#check (3 = 4 → 4 = 3)  -- 3 = 4 → 4 = 3 : Prop
#check (3 < 4 ↔ 4 > 3)  -- 3 < 4 ↔ 4 > 3 : Prop
