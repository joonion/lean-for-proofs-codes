/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check fun (x : Nat) => x + 1
#eval (fun (x : Nat) => x + 1) 5

def increment' : Nat → Nat :=
  fun x => x + 1


def makeAdder (n : Nat) : Nat → Nat :=
  fun x => x + n

#eval (makeAdder 3) 10
#eval (makeAdder 5) 10


def inc : Nat → Nat := (· + 1)
def mul : Nat → Nat → Nat := (· * ·)

#eval inc 5
#eval mul 3 4
