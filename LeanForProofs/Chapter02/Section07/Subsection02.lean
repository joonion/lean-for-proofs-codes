/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def calculation : Nat := Id.run do
  let mut x : Nat := 10
  x := x + 5
  x := x * 2
  return x

#eval calculation  -- 30
