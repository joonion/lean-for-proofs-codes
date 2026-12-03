/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter03InductiveTypes


inductive Bool where
  | false : Bool
  | true : Bool


end Chapter03InductiveTypes


#check Bool.false
#check Bool.true


inductive Operation where
  | add
  | sub
  | mul
  | div
  deriving Repr

#check Operation.add
#check Operation.mul


def calculate (op : Operation) (x y : Nat) : Nat :=
  match op with
  | .add => x + y
  | .sub => x - y
  | .mul => x * y
  | .div => x / y

#eval calculate .add 6 3
#eval calculate .mul 6 3


inductive Shape where
  | square : Nat → Shape
  | rectangle : Nat → Nat → Shape
  deriving Repr

def area : Shape → Nat
  | .square a => a * a
  | .rectangle w h => w * h

#eval area (.square 5)
#eval area (.rectangle 3 4)


-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter03InductiveTypes


inductive Nat where
  | zero : Nat
  | succ : Nat → Nat


end Chapter03InductiveTypes


#eval Nat.zero
#eval Nat.succ Nat.zero
#eval Nat.succ (Nat.succ Nat.zero)
