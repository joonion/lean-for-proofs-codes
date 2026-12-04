/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def reverseSlow {α : Type} : List α → List α
  | [] => []
  | x :: xs => reverseSlow xs ++ [x]

#eval reverseSlow [1, 2, 3, 4]  -- [4, 3, 2, 1]


def reverseAux {α : Type} : List α → List α → List α
  | [], acc => acc
  | x :: xs, acc => reverseAux xs (x :: acc)

def reverseFast {α : Type} (xs : List α) : List α :=
  reverseAux xs []

#eval reverseFast [1, 2, 3, 4]  -- [4, 3, 2, 1]
