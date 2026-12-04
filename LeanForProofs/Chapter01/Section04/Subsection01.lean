/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check 2 + 3 = 5  -- 2 + 3 = 5 : Prop
#check 2 + 3 = 6  -- 2 + 3 = 6 : Prop


theorem first_proof : 2 + 3 = 5 := by
  rfl


-- 연습문제 1.4.1 · 산술 등식의 증명 완성하기
theorem arithmetic_proof : 3 * 4 + 2 = 14 := by
  sorry
