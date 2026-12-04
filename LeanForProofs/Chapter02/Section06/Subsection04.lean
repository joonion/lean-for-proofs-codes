/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def sumOfSquaresWithLet (a b : Nat) : Nat :=
  let aSquared := a * a
  let bSquared := b * b
  aSquared + bSquared

#eval sumOfSquaresWithLet 3 4  -- 25


def absValue (x : Int) : Int :=
  if x < 0 then -x else x

#eval absValue (-5)  -- 5
#eval absValue 0     -- 0
#eval absValue 5     -- 5


def predecessorByMatch (n : Nat) : Nat :=
  match n with
  | 0 => 0
  | k + 1 => k

#eval predecessorByMatch 0  -- 0
#eval predecessorByMatch 5  -- 4


def predecessor : Nat → Nat
  | 0 => 0
  | k + 1 => k

#eval predecessor 0  -- 0
#eval predecessor 5  -- 4
