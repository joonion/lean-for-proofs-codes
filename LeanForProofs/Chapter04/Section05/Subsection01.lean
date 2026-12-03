/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check (3 < 10)
#check (10 < 3)


#eval (2 + 3 == 5)
#eval decide (2 + 3 = 5)
#eval (2 + 3 == 6)
#eval decide (2 + 3 = 6)


def IsEven (n : Nat) : Prop :=
  n % 2 = 0

#check IsEven
#check IsEven 4
#check IsEven 5


-- 연습문제 4.5.1 · 명제와 불리언 값 구분하기
#check true
#check True
#check false
#check False
#check (3 + 4 = 7)
#check (3 + 4 == 7)
#check (decide (3 < 5))
#check (fun n : Nat => n % 2 = 0)
