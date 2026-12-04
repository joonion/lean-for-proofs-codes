/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section07.Subsection03


namespace BooleanSimplification


def SemEquiv (a b : BExpr) : Prop :=
  ∀ env : Env, eval env a = eval env b

example :
    SemEquiv (.conj (.var 0) (.lit true)) (.var 0) := by
  intro env
  simp [eval]


end BooleanSimplification
