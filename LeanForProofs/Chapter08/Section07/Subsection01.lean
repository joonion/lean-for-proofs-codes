/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace BooleanSimplification


inductive BExpr where
  | lit : Bool → BExpr
  | var : Nat → BExpr
  | neg : BExpr → BExpr
  | conj : BExpr → BExpr → BExpr
  | disj : BExpr → BExpr → BExpr
  deriving Repr

def sampleExpr : BExpr :=
  .disj (.conj (.var 0) (.lit true)) (.lit false)

#check sampleExpr
#eval sampleExpr


end BooleanSimplification
