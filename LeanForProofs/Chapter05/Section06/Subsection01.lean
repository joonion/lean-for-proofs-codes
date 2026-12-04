/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (b : Bool) : (!(!b)) = b := by
  cases b with
  | false => rfl
  | true => rfl


-- 연습문제 5.6.1 · 불리언 연산의 성질 증명하기
example (b : Bool) : (b && true) = b := by
  sorry
