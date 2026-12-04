/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter03.Section06.Subsection02


namespace BooleanCaseStudy


def env : Nat → Bool :=
  fun n => n == 0

#eval env 0  -- true
#eval env 1  -- false


def BoolExpr.eval (env : Nat → Bool) : BoolExpr → Bool
  | .lit b => b
  | .var n => env n
  | .neg e => !(BoolExpr.eval env e)
  | .conj a b =>
      BoolExpr.eval env a && BoolExpr.eval env b
  | .disj a b =>
      BoolExpr.eval env a || BoolExpr.eval env b

#eval BoolExpr.eval env expr  -- true


end BooleanCaseStudy
