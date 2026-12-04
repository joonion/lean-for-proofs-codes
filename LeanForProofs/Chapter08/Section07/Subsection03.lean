/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section07.Subsection02


namespace BooleanSimplification


def mkConj : BExpr → BExpr → BExpr
  | .lit false, _ => .lit false
  | _, .lit false => .lit false
  | .lit true, e => e
  | e, .lit true => e
  | a, b => .conj a b

def mkDisj : BExpr → BExpr → BExpr
  | .lit true, _ => .lit true
  | _, .lit true => .lit true
  | .lit false, e => e
  | e, .lit false => e
  | a, b => .disj a b

def mkNeg : BExpr → BExpr
  | .lit b => .lit (!b)
  | .neg e => e
  | e => .neg e


def simplify : BExpr → BExpr
  | .lit b => .lit b
  | .var n => .var n
  | .neg e => mkNeg (simplify e)
  | .conj a b => mkConj (simplify a) (simplify b)
  | .disj a b => mkDisj (simplify a) (simplify b)

#eval simplify sampleExpr


end BooleanSimplification
