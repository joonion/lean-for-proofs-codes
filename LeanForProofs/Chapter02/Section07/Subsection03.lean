/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def absValueDo (n : Int) : Int := Id.run do
  let mut result := n
  if result < 0 then
    result := -result
  return result

#eval absValueDo (-10)  -- 10
#eval absValueDo 10     -- 10


def clampToTen (n : Nat) : Nat := Id.run do
  if n > 10 then
    return 10
  return n

#eval clampToTen 14  -- 10
#eval clampToTen 7   -- 7
