/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a : Nat) : a = a :=
  Eq.refl a

example (a : Nat) : a = a := by
  rfl

example {α : Type} (a : α) : a = a :=
  Eq.refl a
