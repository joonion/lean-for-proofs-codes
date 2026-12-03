/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check 2 + 3 * 4


#check Nat.succ


/--
error: Type mismatch
  "Lean"
has type
  String
but is expected to have type
  Nat
-/
#guard_msgs in
#check ("Lean" : Nat)
