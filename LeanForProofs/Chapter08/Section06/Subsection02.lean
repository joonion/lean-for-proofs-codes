/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def Sorted (xs : List Nat) : Prop :=
  xs.Pairwise (· ≤ ·)

example : Sorted [1, 2, 2, 3] := by
  unfold Sorted
  decide


#check List.Perm.swap
#check List.Perm.cons
#check List.Perm.trans
#check List.Perm.refl


def SortSpec (xs ys : List Nat) : Prop :=
  Sorted ys ∧ xs.Perm ys
