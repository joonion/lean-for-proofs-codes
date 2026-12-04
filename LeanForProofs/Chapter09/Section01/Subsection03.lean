/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section04.Subsection04


example {α : Type} (ys : List α) :
    appendRec [] ys = ys := rfl

example {α : Type} (x : α) (xs ys : List α) :
    appendRec (x :: xs) ys = x :: appendRec xs ys := rfl
