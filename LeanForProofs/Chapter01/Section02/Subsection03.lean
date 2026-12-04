/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#eval 3 + 4   -- 7
#eval 10 - 3  -- 7
#eval 2 * 5   -- 10
#eval 10 / 2  -- 5


#eval "Hello, " ++ "Lean!"  -- "Hello, Lean!"
#eval 3 < 5                 -- true
#eval true && false         -- false


#eval 10 * (10 + 1) / 2  -- 55


#check 42              -- 42 : Nat
#check "Hello, Lean!"  -- "Hello, Lean!" : String
#check true            -- Bool.true : Bool
#check 3 + 4           -- 3 + 4 : Nat
#check 3 < 5           -- 3 < 5 : Prop
