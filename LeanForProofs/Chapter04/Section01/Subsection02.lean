/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check 3
#check 2 + 3
#check true
#check "Lean"
#check [1, 2, 3]


#check Nat.succ
#check (fun n : Nat => n + 1)
#check Nat.add


#check Nat
#check Bool
#check String
#check Nat → Nat
#check List Nat


-- 연습문제 4.1.1 · 항의 타입 확인하기
#check 42
#check 2 * 3 + 1
#check false
#check [true, false]
#check Nat.succ
#check (fun x : Nat => x * x)
#check Nat
#check Bool → Nat
