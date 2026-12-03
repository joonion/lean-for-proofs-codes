/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#print Nat.succ
#print "Hello, Lean!"
#reduce Nat.succ 4
#synth Inhabited Nat
#guard (2 + 3 : Nat) = 5
#print axioms Nat.add_comm
