/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#eval 0 + 0 == 0      -- true
#eval 0 + 1 == 1      -- true
#eval 0 + 2 == 2      -- true
#eval 0 + 100 == 100  -- true

#check ∀ n : Nat, 0 + n = n


#check ∀ P : Nat → Prop,
  P 0 →
  (∀ n : Nat, P n → P (n + 1)) →
  ∀ n : Nat, P n
