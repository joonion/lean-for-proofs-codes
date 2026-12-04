/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section03.Subsection01


open Chapter04Polymorphism (identity)

private def double (n : Nat) : Nat := n + n


#check double    -- double (n : Nat) : Nat
#check double 3  -- double 3 : Nat
#check double 5  -- double 5 : Nat

#check identity
#check identity Nat   -- identity Nat : Nat → Nat
#check identity Bool  -- identity Bool : Bool → Bool
