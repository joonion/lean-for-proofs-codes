/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section07.Subsection01


namespace BooleanSimplification


abbrev Env := Nat → Bool

def sampleEnv : Env :=
  fun n => n == 0

def eval (env : Env) : BExpr → Bool
  | .lit b => b
  | .var n => env n
  | .neg e => !(eval env e)
  | .conj a b => eval env a && eval env b
  | .disj a b => eval env a || eval env b

#eval eval sampleEnv sampleExpr         -- true
#eval eval (fun _ => false) sampleExpr  -- false


end BooleanSimplification
