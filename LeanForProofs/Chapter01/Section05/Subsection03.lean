/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- 교재 실습에서 오류를 직접 확인하려면 아래의 예상 오류 주석과
-- `#guard_msgs in` 줄을 지운다. 그 뒤 `exact` 줄에서 오류를 읽고 증명을 고친다.
/--
error: Type mismatch
  Nat.add_zero n
has type
  n + 0 = n
but is expected to have type
  0 + n = n
-/
#guard_msgs in
example (n : Nat) : 0 + n = n := by
  exact Nat.add_zero n


#check Nat.add_zero
#check Nat.zero_add


example (n : Nat) : 0 + n = n := by
  exact Nat.zero_add n
