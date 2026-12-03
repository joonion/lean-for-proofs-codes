/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example : 2 + 3 = 5 :=
  Eq.refl 5

example : 2 + 3 = 5 := by
  exact Eq.refl 5

example : 2 + 3 = 5 := by
  rfl
