/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def sumRec : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumRec xs

def sumAcc : List Nat → Nat → Nat
  | [], acc => acc
  | x :: xs, acc => sumAcc xs (acc + x)


#eval sumRec [1, 2, 3, 4]
#eval sumAcc [1, 2, 3, 4] 0
#eval sumAcc [1, 2, 3, 4] 5

#check ∀ xs : List Nat, sumAcc xs 0 = sumRec xs
