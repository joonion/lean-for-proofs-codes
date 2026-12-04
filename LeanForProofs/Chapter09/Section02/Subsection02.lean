/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section04.Subsection04


namespace AlgorithmCost


example {α : Type} (xs : List α) :
    (reverseSlow xs).length = xs.length := by
  rw [reverseSlow_eq_reverse, List.length_reverse]


def reverseSlowCost {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => reverseSlowCost xs + xs.length + 1

#eval reverseSlowCost [1, 2, 3, 4]  -- 10


def reverseCostBySize : Nat → Nat
  | 0 => 0
  | n + 1 => reverseCostBySize n + (n + 1)

#eval reverseCostBySize 4  -- 10


end AlgorithmCost
