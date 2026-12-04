/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter03.Section04.Subsection03


private def increment (n : Nat) : Nat := n + 1
private def double (n : Nat) : Nat := n * 2
private def square (n : Nat) : Nat := n * n
private def makeAdder (n : Nat) : Nat → Nat := fun x => x + n


def incrementTwice (x : Nat) : Nat :=
  increment (increment x)

def doubleTwice (x : Nat) : Nat :=
  double (double x)


def twice {α : Type} (f : α → α) (x : α) : α :=
  f (f x)

#eval twice increment 5  -- 7
#eval twice double 5     -- 20
#eval twice square 5     -- 625


def addFive : Nat → Nat := makeAdder 5

#eval addFive 10  -- 15


def applyN {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n + 1, x => f (applyN f n x)

#eval applyN increment 5 0  -- 5
#eval applyN double 4 1     -- 16


-- 연습문제 3.5.3 · 이진 트리의 잎에 함수 적용하기
def mapTree {α β : Type} (f : α → β) :
    BinaryTree α → BinaryTree β :=
  sorry
