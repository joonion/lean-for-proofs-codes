/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#eval (3 - 5 : Nat)    -- 0
#eval (3 - 5 : Int)    -- -2
#eval (3 - 5 : Float)  -- -2.000000

#eval (7 / 2 : Nat)    -- 3
#eval (7 / 2 : Int)    -- 3
#eval (7 / 2 : Float)  -- 3.500000


#eval (7 / 0 : Nat)  -- 0
#eval (7 % 0 : Nat)  -- 7
#eval (7 / 0 : Int)  -- 0
#eval (7 % 0 : Int)  -- 7
