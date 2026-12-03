/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def twice (n : Nat) : Nat := n + n


example (n : Nat) : twice n = n + n := by
  rfl
