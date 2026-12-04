/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Nat.add  -- Nat.add : Nat → Nat → Nat
#print Nat.add


#eval 3 + 4    -- 7
#reduce 3 + 4  -- 7


#guard 3 + 4 == 7
#guard 10 * (10 + 1) / 2 == 55


/-- info: 7 -/
#guard_msgs in
#eval 3 + 4
