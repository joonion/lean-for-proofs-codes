/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def double (n : Nat) : Nat :=
  n + n

#check double    -- double (n : Nat) : Nat
#check double 3  -- double 3 : Nat
#eval double 3   -- 6
