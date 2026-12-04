/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter03.Section06.Subsection03


namespace BooleanCaseStudy


def BoolExpr.simpNeg : BoolExpr → BoolExpr
  | .lit b => .lit (!b)
  | .neg e => e
  | e => .neg e


def BoolExpr.simpConj : BoolExpr → BoolExpr → BoolExpr
  | .lit false, _ => .lit false
  | _, .lit false => .lit false
  | .lit true, e => e
  | e, .lit true => e
  | a, b => .conj a b

def BoolExpr.simpDisj : BoolExpr → BoolExpr → BoolExpr
  | .lit true, _ => .lit true
  | _, .lit true => .lit true
  | .lit false, e => e
  | e, .lit false => e
  | a, b => .disj a b


def BoolExpr.simplify : BoolExpr → BoolExpr
  | .lit b => .lit b
  | .var n => .var n
  | .neg e =>
      BoolExpr.simpNeg (BoolExpr.simplify e)
  | .conj a b =>
      BoolExpr.simpConj
        (BoolExpr.simplify a) (BoolExpr.simplify b)
  | .disj a b =>
      BoolExpr.simpDisj
        (BoolExpr.simplify a) (BoolExpr.simplify b)


#eval BoolExpr.simplify expr
#eval BoolExpr.simplify (.neg (.conj (.lit false) p))

#eval BoolExpr.eval env expr                      -- true
#eval BoolExpr.eval env (BoolExpr.simplify expr)  -- true


end BooleanCaseStudy
