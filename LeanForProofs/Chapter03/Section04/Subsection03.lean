/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check List         -- List.{u} (α : Type u) : Type u
#check List Nat     -- List Nat : Type
#check List Bool    -- List Bool : Type
#check List String  -- List String : Type


-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter03PolymorphicTypes


inductive List (α : Type) where
  | nil : List α
  | cons : α → List α → List α


end Chapter03PolymorphicTypes


#check List.nil (α := Nat)  -- [] : List Nat
#check List.cons (α := Nat)


structure Point (α : Type) where
  x : α
  y : α
  deriving Repr

def pNat : Point Nat :=
  { x := 3, y := 4 }

def pInt : Point Int :=
  { x := -3, y := 4 }

def pFloat : Point Float :=
  { x := 1.5, y := 2.5 }


def swapCoords {α : Type} (p : Point α) : Point α :=
  { x := p.y, y := p.x }

#eval swapCoords pNat    -- { x := 4, y := 3 }
#eval swapCoords pInt    -- { x := 4, y := -3 }
#eval swapCoords pFloat  -- { x := 2.500000, y := 1.500000 }


inductive BinaryTree (α : Type) where
  | leaf : α → BinaryTree α
  | node : BinaryTree α → BinaryTree α → BinaryTree α
  deriving Repr


def numberTree : BinaryTree Nat :=
  .node (.leaf 3) (.leaf 4)

def wordTree : BinaryTree String :=
  .node (.leaf "Hello") (.leaf "Lean")

def countLeaves {α : Type} : BinaryTree α → Nat
  | .leaf _ => 1
  | .node l r => countLeaves l + countLeaves r

#eval countLeaves numberTree  -- 2
#eval countLeaves wordTree    -- 2


-- 연습문제 3.4.3 · 이진 트리의 좌우 반전하기
def branchingTree : BinaryTree Nat :=
  .node (.leaf 1) (.node (.leaf 2) (.leaf 3))
