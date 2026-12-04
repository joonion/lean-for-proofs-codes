/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace AlgorithmCost


def BigO (f g : Nat → Nat) : Prop :=
  ∃ c : Nat, 0 < c ∧
    ∃ n₀ : Nat, ∀ n : Nat, n₀ ≤ n → f n ≤ c * g n

#check BigO  -- AlgorithmCost.BigO (f g : Nat → Nat) : Prop
#check BigO (fun n => 3 * n + 2) (fun n => n)
#check BigO (fun n => n * n) (fun n => n)


end AlgorithmCost
