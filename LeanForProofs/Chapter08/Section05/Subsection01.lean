/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def linearSearch (target : Nat) : List Nat → Bool
  | [] => false
  | x :: xs =>
    if x == target then true
    else linearSearch target xs

#eval linearSearch 7 [4, 7, 2, 9, 5]
#eval linearSearch 6 [4, 7, 2, 9, 5]
#eval linearSearch 3 []
#eval linearSearch 2 [2, 2, 3]
