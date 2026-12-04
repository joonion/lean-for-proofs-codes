/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section05.Subsection01


#check linearSearch 3 [1, 2, 3]    -- Bool
#check 3 ∈ ([1, 2, 3] : List Nat)  -- 3 ∈ [1, 2, 3] : Prop

#check List.not_mem_nil
#check List.mem_cons


def SearchSpec (target : Nat) (xs : List Nat) (r : Bool) :
    Prop :=
  r = true ↔ target ∈ xs


def searchAlwaysTrue (_ : Nat) (_ : List Nat) : Bool :=
  true

def searchAlwaysFalse (_ : Nat) (_ : List Nat) : Bool :=
  false
