/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check fun (x : Nat) => x + 1
#eval (fun (x : Nat) => x + 1) 5  -- 6

def increment' : Nat → Nat :=
  fun x => x + 1


def makeAdder (n : Nat) : Nat → Nat :=
  fun x => x + n

#eval (makeAdder 3) 10  -- 13
#eval (makeAdder 5) 10  -- 15


def inc : Nat → Nat := (· + 1)
def mul : Nat → Nat → Nat := (· * ·)

#eval inc 5    -- 6
#eval mul 3 4  -- 12
