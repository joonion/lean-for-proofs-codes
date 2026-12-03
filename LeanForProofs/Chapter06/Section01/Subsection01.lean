/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check (2 + 3 = 5)
#check (2 + 3 = 6)
#check (3 < 5)


theorem sumEq : 2 + 3 = 5 := rfl
#check sumEq


section
variable (P : Prop)
variable (h : P)

#check P
#check h
end


-- 연습문제 6.1.1 · 명제와 증명 구분하기
#check (2 + 3)
#check (2 + 3 = 5)
#check (2 + 3 = 6)
#check (rfl : 2 + 3 = 5)
