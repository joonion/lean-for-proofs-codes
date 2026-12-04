/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def fibonacci : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fibonacci (n + 1) + fibonacci n

#eval fibonacci 0   -- 0
#eval fibonacci 1   -- 1
#eval fibonacci 5   -- 5
#eval fibonacci 10  -- 55
