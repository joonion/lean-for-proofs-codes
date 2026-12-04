/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def numbers : List Nat := [1, 2, 3]

#eval numbers   -- [1, 2, 3]
#check numbers  -- numbers : List Nat


#check List.nil  -- List.nil.{u} {α : Type u} : List α
#check List.cons

#eval 1 :: [2, 3]        -- [1, 2, 3]
#eval 1 :: 2 :: 3 :: []  -- [1, 2, 3]


inductive NatTree where
  | leaf : Nat → NatTree
  | node : NatTree → NatTree → NatTree
  deriving Repr

def sampleTree : NatTree :=
  .node
    (.leaf 3)
    (.node (.leaf 4) (.leaf 5))
