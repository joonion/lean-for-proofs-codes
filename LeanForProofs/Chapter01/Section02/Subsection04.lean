/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Nat.add
#print Nat.add


#eval 3 + 4
#reduce 3 + 4


#guard 3 + 4 == 7
#guard 10 * (10 + 1) / 2 == 55


/-- info: 7 -/
#guard_msgs in
#eval 3 + 4
