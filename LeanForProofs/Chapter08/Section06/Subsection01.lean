/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def insertNat (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys =>
    if x ≤ y then x :: y :: ys
    else y :: insertNat x ys

#eval insertNat 3 [1, 2, 4, 5]
#eval insertNat 0 [1, 2, 4, 5]
#eval insertNat 6 [1, 2, 4, 5]
#eval insertNat 2 [1, 2, 4, 5]
#eval insertNat 3 []


def insertionSort : List Nat → List Nat
  | [] => []
  | x :: xs => insertNat x (insertionSort xs)

#eval insertionSort [4, 2, 5, 1, 3]
#eval insertionSort [3, 1, 3, 2, 1]
#eval insertionSort []
