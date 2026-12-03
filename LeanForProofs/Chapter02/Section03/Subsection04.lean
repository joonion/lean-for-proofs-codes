/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#eval !true
#eval true && false
#eval true || false


#check (3 < 4 ∧ 4 < 5)
#check (3 = 4 ∨ 4 = 4)
#check (¬ (3 = 4))
#check (3 = 4 → 4 = 3)
#check (3 < 4 ↔ 4 > 3)
