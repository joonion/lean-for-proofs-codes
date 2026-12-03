/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter06.Section05.Subsection01


#check (3 < 5)
#eval decide (3 < 5)
example : 3 < 5 := by decide


#check True
#check False
#check true
#check false
#check (3 = 5)
#check (3 == 5)
#eval (3 == 5)


#check Positive 3
#check Positive 0
#check isPositive 3
#eval isPositive 3
#eval isPositive 0


#check (true : Prop)
#check (3 < 5 : Bool)
#eval (3 < 5 : Bool)


-- 연습문제 6.8.1 · 명제와 계산 결과 구분하기
#check (5 = 5)
#check (5 == 5)
#check (3 < 7)
#check (decide (3 < 7))
#check (True ∧ False)
#check (true && false)
