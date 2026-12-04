/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check True   -- True : Prop
#check False  -- False : Prop
#print True
#print False


-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter06TrueFalse


inductive True : Prop where
  | intro : True

inductive False : Prop


end Chapter06TrueFalse


example : True := True.intro

example : True := by
  constructor


-- 연습문제 6.4.1 · 참을 나타내는 명제의 증명
example (P : Prop) : P ∧ True ↔ P := by
  sorry
