/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section02.Subsection03


inductive BinTree (α : Type) where
  | leaf : BinTree α
  | node : BinTree α → α → BinTree α → BinTree α
  deriving Repr


def mirror {α : Type} : BinTree α → BinTree α
  | .leaf => .leaf
  | .node l x r => .node (mirror r) x (mirror l)


theorem mirrorMirror {α : Type} (t : BinTree α) :
    mirror (mirror t) = t := by
  induction t with
  | leaf => rfl
  | node l x r ihL ihR => simp only [mirror, ihL, ihR]


def nodeCount {α : Type} : BinTree α → Nat
  | .leaf => 0
  | .node l _ r => nodeCount l + nodeCount r + 1

theorem mirrorNodeCount {α : Type} (t : BinTree α) :
    nodeCount (mirror t) = nodeCount t := by
  induction t with
  | leaf => rfl
  | node l x r ihL ihR =>
    simp only [mirror, nodeCount, ihL, ihR]
    rw [addComm (nodeCount r) (nodeCount l)]


-- 연습문제 7.4.4 · 이진 트리의 높이 보존
namespace BinTree


def height {α : Type} : BinTree α → Nat
  | .leaf => 0
  | .node l _ r => 1 + max (height l) (height r)


end BinTree


theorem mirrorHeight {α : Type} (t : BinTree α) :
    (mirror t).height = t.height := by
  sorry
