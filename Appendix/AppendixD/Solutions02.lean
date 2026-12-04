/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- 연습문제 2.4.1 · 여러 기본 타입의 값 정의하기
def sampleCount : Nat := 3
def lessonTitle : String := "Lean"
def isReady : Bool := true

#check sampleCount  -- sampleCount : Nat
#check lessonTitle  -- lessonTitle : String
#check isReady      -- isReady : Bool


-- 연습문제 2.4.3 · 원의 넓이와 둘레 정의하기
def pi : Float := 3.14159
def radius : Float := 5.0

def circleArea : Float := pi * radius * radius
def circumference : Float := 2 * pi * radius

#check circleArea     -- circleArea : Float
#check circumference  -- circumference : Float
#eval circleArea      -- 78.539750
#eval circumference   -- 31.415900


-- 연습문제 2.4.4 · 선언 순서 오류 고치기
def posterWidth : Nat := 5
def posterArea : Nat := posterWidth * 12
#eval posterArea  -- 60


-- 연습문제 2.5.1 · 절댓값 구하기
def x : Int := -15

def absoluteValue : Int :=
  if x < 0 then -x else x

#eval absoluteValue  -- 15


-- 연습문제 2.5.2 · 세 자연수 중 최댓값 구하기
def a : Nat := 15
def b : Nat := 27
def c : Nat := 19

def maximum : Nat :=
  let largerOfFirstTwo := if a ≥ b then a else b
  if largerOfFirstTwo ≥ c then largerOfFirstTwo else c

#eval maximum  -- 27


-- 연습문제 2.5.3 · 점수에 따른 등급 분류
def score : Nat := 85

def grade : Char :=
  if score ≥ 90 then 'A'
  else if score ≥ 80 then 'B'
  else if score ≥ 70 then 'C'
  else if score ≥ 60 then 'D'
  else 'F'

#eval grade  -- 'B'


-- 연습문제 2.5.4 · 불리언 값 뒤집기
def flag : Bool := true

def negatedFlag : Bool :=
  match flag with
  | true => false
  | false => true

#eval negatedFlag  -- false


-- 연습문제 2.5.5 · 월에 따른 계절 구분
def month : Nat := 4

def season : String :=
  match month with
  | 3 | 4 | 5 => "spring"
  | 6 | 7 | 8 => "summer"
  | 9 | 10 | 11 => "autumn"
  | 12 | 1 | 2 => "winter"
  | _ => "unknown"

#eval season  -- "spring"


-- 연습문제 2.5.6 · 자연수의 전임자 구하기
def predInput : Nat := 10

def predValue : Nat :=
  match predInput with
  | 0 => 0
  | k + 1 => k

#eval predValue  -- 9


-- 연습문제 2.5.7 · 자연수의 홀짝 판별
def parityInput : Nat := 17

def parityByIf : String :=
  if parityInput % 2 = 0 then "even" else "odd"

def parityByMatch : String :=
  match parityInput % 2 with
  | 0 => "even"
  | _ => "odd"

#eval parityByIf     -- "odd"
#eval parityByMatch  -- "odd"


-- 연습문제 2.5.8 · 패턴 매칭 완성하기
def statusFlag : Bool := true

def readyText : String :=
  match statusFlag with
  | true => "ready"
  | false => "waiting"

#eval readyText  -- "ready"


-- 연습문제 2.6.1 · 정육면체의 부피 구하기
def cube (n : Nat) : Nat :=
  n * n * n

#eval cube 3  -- 27
#eval cube 0  -- 0


-- 연습문제 2.6.2 · 직육면체의 부피 구하기
def cuboidVolume (w h d : Nat) : Nat :=
  w * h * d

#eval cuboidVolume 2 3 4  -- 24
#eval cuboidVolume 2 0 4  -- 0


-- 연습문제 2.6.3 · 두 자연수의 제곱의 합 구하기
def square (n : Nat) : Nat := n * n

def sumOfSquares (a b : Nat) : Nat :=
  square a + square b

#eval sumOfSquares 3 4  -- 25
#eval sumOfSquares 0 5  -- 25
#eval sumOfSquares 2 2  -- 8


-- 연습문제 2.6.4 · 짝수 판별 함수 작성하기
def isEven (n : Nat) : Bool :=
  n % 2 == 0

#check (isEven : Nat → Bool)  -- isEven : Nat → Bool
#eval isEven 0                -- true
#eval isEven 6                -- true
#eval isEven 7                -- false


-- 연습문제 2.6.5 · 세 정수 중 최댓값 구하기
def maxOfThree (a b c : Int) : Int :=
  let larger := if a ≥ b then a else b
  if larger ≥ c then larger else c

#eval maxOfThree (-8) (-3) (-5)  -- -3
#eval maxOfThree 2 7 7           -- 7
#eval maxOfThree 0 (-4) 9        -- 9


-- 연습문제 2.6.6 · 자연수의 전임자 구하기
def predOrZero : Nat → Nat
  | 0 => 0
  | k + 1 => k

#eval predOrZero 0   -- 0
#eval predOrZero 1   -- 0
#eval predOrZero 10  -- 9


-- 연습문제 2.6.7 · 거듭제곱 구하기
def power (a : Nat) : Nat → Nat
  | 0 => 1
  | n + 1 => a * power a n

#eval power 2 0  -- 1
#eval power 2 5  -- 32
#eval power 3 4  -- 81
#eval power 0 3  -- 0


-- 연습문제 2.6.8 · 자연수의 제곱의 합 구하기
def sumSquares : Nat → Nat
  | 0 => 0
  | n + 1 => sumSquares n + (n + 1) ^ 2

#eval sumSquares 0   -- 0
#eval sumSquares 1   -- 1
#eval sumSquares 3   -- 14
#eval sumSquares 5   -- 55
#eval sumSquares 10  -- 385


-- 연습문제 2.6.9 · 재귀적으로 곱셈 구현하기
def myMul (a : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => a + myMul a n

#eval myMul 3 0  -- 0
#eval myMul 3 4  -- 12
#eval myMul 0 5  -- 0


-- 연습문제 2.6.10 · 재귀 함수의 오류 수정하기
def countOnes : Nat → Nat
  | 0 => 0
  | n + 1 => 1 + countOnes n

#eval countOnes 0  -- 0
#eval countOnes 4  -- 4


-- 연습문제 2.6.11 · 삼각수의 두 가지 구현
def triangularFormula (n : Nat) : Nat :=
  n * (n + 1) / 2

def triangularRec : Nat → Nat
  | 0 => 0
  | n + 1 => triangularRec n + (n + 1)

#eval triangularFormula 10  -- 55
#eval triangularRec 10      -- 55
#guard triangularFormula 10 = triangularRec 10


-- 연습문제 2.7.1 · 순차적인 계산 수행하기
def addThreeThenDouble (n : Nat) : Nat := Id.run do
  let increased := n + 3
  return increased * 2

#eval addThreeThenDouble 0  -- 6
#eval addThreeThenDouble 4  -- 14


-- 연습문제 2.7.2 · 두 값의 교환
def swapDigits (a b : Nat) : Nat := Id.run do
  let mut x := a
  let mut y := b
  let oldX := x
  x := y
  y := oldX
  return 10 * x + y

#eval swapDigits 3 7  -- 73
#eval swapDigits 1 0  -- 1


-- 연습문제 2.7.3 · 정수의 절댓값 구하기
def absValueDo (n : Int) : Int := Id.run do
  let mut result := n
  if result < 0 then
    result := -result
  return result

#eval absValueDo (-7)  -- 7
#eval absValueDo 0     -- 0
#eval absValueDo 7     -- 7


-- 연습문제 2.7.4 · while을 이용한 팩토리얼
def factorialWhile (n : Nat) : Nat := Id.run do
  let mut i := 1
  let mut total := 1
  while i ≤ n do
    total := total * i
    i := i + 1
  return total

#eval factorialWhile 0  -- 1
#eval factorialWhile 3  -- 6
#eval factorialWhile 5  -- 120


-- 연습문제 2.7.5 · for를 이용한 팩토리얼
def factorialLoop (n : Nat) : Nat := Id.run do
  let mut total := 1
  for i in 1...=n do
    total := total * i
  return total

#eval factorialLoop 0   -- 1
#eval factorialLoop 1   -- 1
#eval factorialLoop 3   -- 6
#eval factorialLoop 5   -- 120
#eval factorialLoop 10  -- 3628800


-- 연습문제 2.7.6 · 거듭제곱 구하기
def powerLoop (a n : Nat) : Nat := Id.run do
  let mut total := 1
  for _ in 1...=n do
    total := total * a
  return total

#eval powerLoop 2 0  -- 1
#eval powerLoop 2 5  -- 32
#eval powerLoop 3 4  -- 81
#eval powerLoop 0 3  -- 0


-- 연습문제 2.7.7 · 짝수의 합 구하기
def sumEven (n : Nat) : Nat := Id.run do
  let mut total := 0
  for i in 1...=n do
    if i % 2 == 1 then
      continue
    total := total + i
  return total

#eval sumEven 0   -- 0
#eval sumEven 6   -- 12
#eval sumEven 10  -- 30


-- 연습문제 2.7.8 · 소수 판별하기
def isPrimeLoop (n : Nat) : Bool := Id.run do
  if n < 2 then
    return false
  let mut prime := true
  for i in 2...n do
    if n % i == 0 then
      prime := false
      break
  return prime

#eval isPrimeLoop 0   -- false
#eval isPrimeLoop 1   -- false
#eval isPrimeLoop 2   -- true
#eval isPrimeLoop 15  -- false
#eval isPrimeLoop 17  -- true


-- 연습문제 2.7.9 · 최대공약수 구하기
def gcdLoop (a b : Nat) : Nat := Id.run do
  let mut x := a
  let mut y := b
  while y ≠ 0 do
    let r := x % y
    x := y
    y := r
  return x

#eval gcdLoop 48 18  -- 6
#eval gcdLoop 12 8   -- 4
#eval gcdLoop 17 13  -- 1
#eval gcdLoop 10 0   -- 10


-- 연습문제 2.7.10 · 삼각수의 구현 방법 비교하기
namespace ImperativeTriangleChecks

def triangularRec : Nat → Nat
  | 0 => 0
  | n + 1 => triangularRec n + (n + 1)

def triangularWhile (n : Nat) : Nat := Id.run do
  let mut i := 1
  let mut total := 0
  while i ≤ n do
    total := total + i
    i := i + 1
  return total

def triangularFor (n : Nat) : Nat := Id.run do
  let mut total := 0
  for i in 1...=n do
    total := total + i
  return total


#guard triangularWhile 0 = triangularRec 0
#guard triangularFor 0 = triangularRec 0
#guard triangularWhile 5 = triangularRec 5
#guard triangularFor 5 = triangularRec 5


end ImperativeTriangleChecks
