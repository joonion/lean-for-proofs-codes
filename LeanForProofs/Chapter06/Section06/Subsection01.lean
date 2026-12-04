/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check (∃ n : Nat, n + 1 = 5)  -- ∃ n, n + 1 = 5 : Prop
#check (∃ n : Nat, n * n = 4)  -- ∃ n, n * n = 4 : Prop
#check (∃ n : Nat, n + 1 = 0)  -- ∃ n, n + 1 = 0 : Prop


section
variable (α : Type) (P : α → Prop)

#check (∃ x : α, P x)  -- ∃ x, P x : Prop
#check Exists P        -- Exists P : Prop
#print Exists
end


-- Adapted from Lean 4 v4.36.0, Init/Core.lean, with a teaching namespace.
-- Copyright (c) 2014 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter06ExistentialQuantifier


inductive Exists {α : Sort u} (p : α → Prop) : Prop where
  | intro (w : α) (h : p w) : Exists p


end Chapter06ExistentialQuantifier
