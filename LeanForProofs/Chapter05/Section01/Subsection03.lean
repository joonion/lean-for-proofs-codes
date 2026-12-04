/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check @Eq  -- @Eq : {α : Sort u_1} → α → α → Prop
#print Eq
#check @Eq.refl  -- ∀ {α : Sort u_1} (a : α), a = a


-- Adapted from Lean 4 v4.36.0, Init/Prelude.lean, with a teaching namespace.
-- Copyright (c) 2020 Microsoft Corporation. All rights reserved.
-- Licensed under Apache-2.0. See LICENSE in the practice project.
namespace Chapter05PropositionalEquality


inductive Eq {α : Sort u} (a : α) : α → Prop where
  | refl : Eq a a


end Chapter05PropositionalEquality


#check Eq 3 3     -- 3 = 3 : Prop
#check Eq 3 4     -- 3 = 4 : Prop
#check 3 = 3      -- 3 = 3 : Prop
#check 3 = 4      -- 3 = 4 : Prop
#check Eq.refl 3  -- Eq.refl 3 : 3 = 3


-- 연습문제 5.1.3 · Eq와 =의 관계 이해하기
#check Eq true false
#check true = true
#check Eq true true
#check true = false
