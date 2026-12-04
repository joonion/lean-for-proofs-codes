/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section04.Subsection04


#eval reverseSlow [1, 2, 3, 4]  -- [4, 3, 2, 1]
#eval reverseFast [1, 2, 3, 4]  -- [4, 3, 2, 1]
#check @reverse_correct
#check @reverseSlow_eq_reverse
