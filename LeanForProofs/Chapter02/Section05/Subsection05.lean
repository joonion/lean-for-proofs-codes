/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def oneOrMany : String :=
  match (1 : Nat) with
  | 1 => "one"
  | _ => "many"

#eval oneOrMany  -- "one"


def bitValue : Nat :=
  match true with
  | true => 1
  | false => 0

#eval bitValue  -- 1


def categoryInput : Nat := 1

#eval
  if categoryInput = 0 then "zero"
  else if categoryInput = 1 then "one"
  else "many"

#eval
  match categoryInput with
  | 0 => "zero"
  | 1 => "one"
  | _ => "many"
