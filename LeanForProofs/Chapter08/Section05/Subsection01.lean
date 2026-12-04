/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def linearSearch (target : Nat) : List Nat → Bool
  | [] => false
  | x :: xs =>
    if x == target then true
    else linearSearch target xs

#eval linearSearch 7 [4, 7, 2, 9, 5]  -- true
#eval linearSearch 6 [4, 7, 2, 9, 5]  -- false
#eval linearSearch 3 []               -- false
#eval linearSearch 2 [2, 2, 3]        -- true
