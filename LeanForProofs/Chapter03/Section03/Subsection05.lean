/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def sumList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumList xs

#eval sumList [1, 2, 3, 4]  -- 10


def appendList : List Nat → List Nat → List Nat
  | [], ys => ys
  | x :: xs, ys => x :: appendList xs ys

#eval appendList [1, 2] [3, 4]  -- [1, 2, 3, 4]
#eval [1, 2] ++ [3, 4]          -- [1, 2, 3, 4]


private inductive NatTree where
  | leaf : Nat → NatTree
  | node : NatTree → NatTree → NatTree

private def sampleTree : NatTree :=
  .node
    (.leaf 3)
    (.node (.leaf 4) (.leaf 5))


def treeSum : NatTree → Nat
  | .leaf n => n
  | .node left right => treeSum left + treeSum right

#eval treeSum sampleTree  -- 12
