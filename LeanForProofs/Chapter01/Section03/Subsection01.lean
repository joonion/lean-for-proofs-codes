/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def isPrime (n : Nat) : Prop :=
  n > 1 ∧ ∀ d : Nat,
    d ∣ n → (d = 1 ∨ d = n)
