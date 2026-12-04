/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter05.Section01.Subsection02


theorem fiveSelf : 5 = 5 := Eq.refl 5

#check fiveNat   -- fiveNat : Nat
#check fiveSelf  -- fiveSelf : 5 = 5


example : 5 = 5 := Eq.refl 5
example : 2 + 3 = 5 := Eq.refl 5
example : 2 + 3 = 5 := rfl


example (n : Nat) : n + 0 = n := rfl


example : 0 + 4 = 4 := rfl
