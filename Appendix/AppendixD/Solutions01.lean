/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter01.Section03.Subsection03


-- 연습문제 1.2.1 · 다른 인사말 출력하기
#print "Hello, triangular numbers!"


-- 연습문제 1.2.2 · 산술식의 값 계산하기
#eval 8 + 5   -- 13
#eval 18 / 3  -- 6


-- 연습문제 1.2.3 · 여러 식의 타입 확인하기
#check 9       -- 9 : Nat
#check "Lean"  -- "Lean" : String
#check false   -- Bool.false : Bool
#check 2 < 4   -- 2 < 4 : Prop


-- 연습문제 1.2.4 · 식의 값과 타입 비교하기
#eval 6 * 7   -- 42
#check 6 * 7  -- 6 * 7 : Nat


-- 연습문제 1.2.5 · 자연수 곱셈의 선언 확인하기
#check Nat.mul  -- Nat.mul : Nat → Nat → Nat
#print Nat.mul


-- 연습문제 1.2.6 · 삼각수 계산 결과 검사하기
#eval 100 * (100 + 1) / 2   -- 5050
#check 100 * (100 + 1) / 2  -- 100 * (100 + 1) / 2 : Nat
#guard 100 * (100 + 1) / 2 == 5050


-- 연습문제 1.3.1 · 중간 약수가 없다는 조건 적기
#check isPrime'  -- isPrime' (n : Nat) : Prop


-- 연습문제 1.3.2 · 모든 소수가 2 이상이라는 명제 적기
#check ∀ n : Nat, isPrime n → n ≥ 2


-- 연습문제 1.4.1 · 산술 등식의 증명 완성하기
theorem arithmetic_proof : 3 * 4 + 2 = 14 := by
  rfl


-- 연습문제 1.4.2 · 가정을 도입하기 전후의 상태 비교하기
theorem implication_proof (P : Prop) : P → P := by
  intro h
  exact h


-- 연습문제 1.4.3 · 오류 메시지에서 실제 타입과 기대 타입 찾기
theorem and_right_example (P Q : Prop) : P ∧ Q → Q := by
  intro h
  exact h.right


-- 연습문제 1.4.4 · 같은 가정으로 두 목표 해결하기
theorem and_duplicate (P : Prop) : P → P ∧ P := by
  intro h
  constructor
  · exact h
  · exact h
