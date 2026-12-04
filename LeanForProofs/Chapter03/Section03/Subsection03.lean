/-
Copyright (c) 2026 Joonion Bae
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


#check Bool.false  -- Bool.false : Bool
#check Bool.true   -- Bool.true : Bool


inductive Operation where
  | add
  | sub
  | mul
  | div
  deriving Repr

#check Operation.add  -- Operation.add : Operation
#check Operation.mul  -- Operation.mul : Operation


def calculate (op : Operation) (x y : Nat) : Nat :=
  match op with
  | .add => x + y
  | .sub => x - y
  | .mul => x * y
  | .div => x / y

#eval calculate .add 6 3  -- 9
#eval calculate .mul 6 3  -- 18


inductive Shape where
  | square : Nat → Shape
  | rectangle : Nat → Nat → Shape
  deriving Repr

def area : Shape → Nat
  | .square a => a * a
  | .rectangle w h => w * h

#eval area (.square 5)       -- 25
#eval area (.rectangle 3 4)  -- 12


-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter03InductiveTypes


inductive Nat where
  | zero : Nat
  | succ : Nat → Nat


end Chapter03InductiveTypes


#eval Nat.zero                      -- 0
#eval Nat.succ Nat.zero             -- 1
#eval Nat.succ (Nat.succ Nat.zero)  -- 2
