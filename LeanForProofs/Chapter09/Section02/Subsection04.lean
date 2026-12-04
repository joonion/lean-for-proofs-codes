/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section02.Subsection01
import LeanForProofs.Chapter09.Section02.Subsection02
import LeanForProofs.Chapter09.Section02.Subsection03


namespace AlgorithmCost


#check
  (∀ {α : Type} (xs : List α),
    (listLengthWithCost xs).1 = listLength xs)

#check
  (∀ {α : Type} (xs : List α),
    (listLengthWithCost xs).2 = listLengthCost xs)


def incorrectCost {α : Type} (_ : List α) : Nat := 0

#eval incorrectCost [10]   -- 0
#eval listLengthCost [10]  -- 1


#check
  (∀ {α : Type} (xs : List α),
    listLengthCost xs = xs.length)

#check
  (∀ n : Nat, reverseCostBySize n = n * (n + 1) / 2)

#check
  (∀ (target : Nat) (xs : List Nat),
    (linearSearchWithCost target xs).2 ≤ xs.length)


end AlgorithmCost
