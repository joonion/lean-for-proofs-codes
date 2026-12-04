/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter03.Section06.Subsection04


namespace BooleanCaseStudy


def environments : List (Nat → Bool) :=
  [ fun _ => false,
    fun n => n == 1,
    fun n => n == 0,
    fun _ => true]

#eval
  let simplified := BoolExpr.simplify expr
  environments.map fun env =>
    (BoolExpr.eval env expr, BoolExpr.eval env simplified)


#check
  (∀ (env : Nat → Bool) (e : BoolExpr),
    BoolExpr.eval env (BoolExpr.simplify e) =
      BoolExpr.eval env e)


end BooleanCaseStudy
