/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace BooleanCaseStudy


inductive BoolExpr where
  | lit : Bool → BoolExpr
  | var : Nat → BoolExpr
  | neg : BoolExpr → BoolExpr
  | conj : BoolExpr → BoolExpr → BoolExpr
  | disj : BoolExpr → BoolExpr → BoolExpr
  deriving Repr


def p : BoolExpr := .var 0
def q : BoolExpr := .var 1

def expr : BoolExpr :=
  .disj
    (.conj p (.lit true))
    (.neg (.neg q))

#check expr  -- BooleanCaseStudy.expr : BoolExpr
#eval expr


end BooleanCaseStudy
