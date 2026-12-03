/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- 연습문제 1.3.1 · 계산식을 인수로 넘기기
private def twice (n : Nat) : Nat := n + n


#eval twice (3 + 4)
#eval twice 3 + 4


-- 연습문제 1.4.1 · 화살표로 함수 타입 적기
#check Nat → Bool


-- 연습문제 1.4.2 · 두 기호로 명제 적기
#check ∀ n : Nat, n ≤ n


-- 연습문제 1.5.1 · 제곱 함수의 타입 표시하기
def square (n : Nat) : Nat := n * n

#check (square : Nat → Nat)


-- 연습문제 1.5.2 · 제곱의 정의로 증명하기
example (n : Nat) : square n = n * n := by
  rfl


-- 연습문제 1.5.3 · 덧셈의 다른 쪽 고치기
#check Nat.add_zero

example (n : Nat) : n + 0 = n := by
  exact Nat.add_zero n
