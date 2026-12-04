/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def dataIdentity (α : Type) : α → α :=
  fun x => x

theorem proofIdentity (P : Prop) : P → P :=
  fun h => h

#check dataIdentity Nat    -- dataIdentity Nat : Nat → Nat
#check proofIdentity True  -- True → True


theorem applyProof (P Q : Prop)
    (h : P → Q) (hp : P) : Q :=
  h hp


#check (n : Nat) → n + 0 = n
#check ∀ n : Nat, n + 0 = n
