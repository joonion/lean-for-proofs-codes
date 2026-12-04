/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter07NaturalNumbers


inductive Nat where
  | zero : Nat
  | succ : Nat → Nat


end Chapter07NaturalNumbers


#check Nat.zero  -- Nat.zero : Nat
#check Nat.succ  -- Nat.succ (n : Nat) : Nat

#eval Nat.zero                      -- 0
#eval Nat.succ Nat.zero             -- 1
#eval Nat.succ (Nat.succ Nat.zero)  -- 2


#check Nat.rec
