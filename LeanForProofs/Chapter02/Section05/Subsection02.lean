/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def x : Int := -7

def signLabel : String :=
  if x < 0 then
    "negative"
  else if x = 0 then
    "zero"
  else
    "positive"

#eval signLabel  -- "negative"
