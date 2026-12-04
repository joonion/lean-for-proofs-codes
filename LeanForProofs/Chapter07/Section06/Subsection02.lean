/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Nat.rec
#check Nat.strongRecOn


theorem strongInduction (P : Nat → Prop)
    (step : ∀ n : Nat,
      (∀ m : Nat, m < n → P m) → P n)
    (n : Nat) : P n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    exact step n ih


example (n : Nat) : n < n + 2 := by
  omega

example (n : Nat) : n + 1 < n + 2 := by
  omega
