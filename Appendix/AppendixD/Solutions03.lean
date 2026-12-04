/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter03.Section04.Subsection03
import LeanForProofs.Chapter03.Section06.Subsection04


-- 연습문제 3.1.1 · 순수 함수와 출력 동작 비교하기
private def double (n : Nat) : Nat :=
  n + n

private def doubleWithPrint (n : Nat) : IO Nat := do
  IO.println n
  return n + n


#check (double)           -- double : Nat → Nat
#check (doubleWithPrint)  -- doubleWithPrint : Nat → IO Nat
#eval double 3            -- 6
#eval doubleWithPrint 3


-- 연습문제 3.1.2 · 세제곱의 계산 과정 나타내기
private def cube (x : Nat) : Nat :=
  x * x * x


#eval cube (2 + 1)  -- 27


-- 연습문제 3.1.3 · 두 배를 만드는 식 비교하기
private def double₁ (n : Nat) : Nat :=
  n + n

private def double₂ (n : Nat) : Nat :=
  2 * n


#eval double₁ 0  -- 0
#eval double₂ 0  -- 0
#eval double₁ 7  -- 14
#eval double₂ 7  -- 14


-- 연습문제 3.2.1 · 거듭제곱의 재귀 호출 따라가기
def power (a : Nat) : Nat → Nat
  | 0 => 1
  | n + 1 => a * power a n

#eval power 2 5  -- 32


-- 연습문제 3.2.2 · 처음 몇 개의 양의 홀수 더하기
def sumOdd : Nat → Nat
  | 0 => 0
  | n + 1 => sumOdd n + (2 * n + 1)

#eval sumOdd 0  -- 0
#eval sumOdd 1  -- 1
#eval sumOdd 2  -- 4
#eval sumOdd 3  -- 9
#eval sumOdd 5  -- 25


-- 연습문제 3.2.4 · 자연수의 합을 꼬리 재귀로 구하기
private def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => (n + 1) + sumTo n


def sumToAux : Nat → Nat → Nat
  | 0, acc => acc
  | n + 1, acc => sumToAux n (acc + (n + 1))

def sumToTR (n : Nat) : Nat :=
  sumToAux n 0

#eval (sumTo 0, sumToTR 0)    -- (0, 0)
#eval (sumTo 1, sumToTR 1)    -- (1, 1)
#eval (sumTo 4, sumToTR 4)    -- (10, 10)
#eval (sumTo 10, sumToTR 10)  -- (55, 55)


-- 연습문제 3.2.5 · 기저 사례에 닿도록 재귀 호출 고치기
def countdown : Nat → Nat
  | 0 => 0
  | n + 1 => countdown n

#eval countdown 0  -- 0
#eval countdown 1  -- 0
#eval countdown 3  -- 0


-- 연습문제 3.3.1 · 직사각형의 넓이와 둘레 구하기
structure Rectangle where
  width : Nat
  height : Nat
  deriving Repr

def rectangleArea (r : Rectangle) : Nat :=
  r.width * r.height

def rectanglePerimeter (r : Rectangle) : Nat :=
  2 * (r.width + r.height)

#eval rectangleArea { width := 3, height := 4 }       -- 12
#eval rectanglePerimeter { width := 3, height := 4 }  -- 14


-- 연습문제 3.3.2 · 몫이 있는 경우만 돌려주기
def safeDiv (x y : Nat) : Option Nat :=
  if y = 0 then none else some (x / y)

#eval safeDiv 12 3  -- some 4
#eval safeDiv 7 2   -- some 3
#eval safeDiv 7 0   -- none


-- 연습문제 3.3.3 · 방향을 시계 방향으로 돌리기
inductive Direction where
  | north
  | east
  | south
  | west
  deriving Repr

def turnRight : Direction → Direction
  | .north => .east
  | .east => .south
  | .south => .west
  | .west => .north

#eval turnRight .north  -- Direction.east
#eval turnRight .east   -- Direction.south
#eval turnRight .south  -- Direction.west
#eval turnRight .west   -- Direction.north


-- 연습문제 3.3.4 · 그림의 이진 트리를 코드로 만들기
inductive NatTree where
  | leaf : Nat → NatTree
  | node : NatTree → NatTree → NatTree
  deriving Repr

private def sampleTree : NatTree :=
  .node
    (.leaf 3)
    (.node (.leaf 4) (.leaf 5))


def exerciseTree : NatTree :=
  .node
    (.node (.leaf 2) (.leaf 7))
    (.leaf 11)

#eval exerciseTree


-- 연습문제 3.3.5 · 리스트의 길이 구하기
def lengthList : List Nat → Nat
  | [] => 0
  | _ :: xs => 1 + lengthList xs

#eval lengthList []            -- 0
#eval lengthList [1]           -- 1
#eval lengthList [1, 2, 3, 4]  -- 4


-- 연습문제 3.3.6 · 이진 트리의 높이 구하기
def treeHeight : NatTree → Nat
  | .leaf _ => 0
  | .node left right =>
    1 + max (treeHeight left) (treeHeight right)

#eval treeHeight (.leaf 7)   -- 0
#eval treeHeight sampleTree  -- 2


-- 연습문제 3.4.1 · 순서쌍의 두 값 바꾸기
def swap (α β : Type) (p : α × β) : β × α :=
  (p.2, p.1)

#eval swap Nat Bool (3, true)      -- (true, 3)
#eval swap String Nat ("Lean", 4)  -- (4, "Lean")


-- 연습문제 3.4.2 · 여러 타입의 리스트 연결하기
def appendPoly {α : Type} : List α → List α → List α
  | [], ys => ys
  | x :: xs, ys => x :: appendPoly xs ys

#eval appendPoly [1, 2] [3, 4]         -- [1, 2, 3, 4]
#eval appendPoly ["A", "B"] ["C"]      -- ["A", "B", "C"]
#eval appendPoly [true] [false, true]


-- 연습문제 3.4.3 · 이진 트리의 좌우 반전하기
def mirrorTree {α : Type} : BinaryTree α → BinaryTree α
  | .leaf x => .leaf x
  | .node l r => .node (mirrorTree r) (mirrorTree l)

#eval mirrorTree branchingTree
#eval mirrorTree wordTree
#eval mirrorTree (mirrorTree branchingTree)


-- 연습문제 3.5.1 · 람다 식으로 함수 만들기
#check fun (n : Nat) => 3 * n  -- fun n => 3 * n : Nat → Nat
#check fun (x y : Nat) => x * x + y * y
#check fun (p : Nat × Bool) => (p.2, p.1)

#eval (fun (n : Nat) => 3 * n) 4              -- 12
#eval (fun (x y : Nat) => x * x + y * y) 3 4  -- 25
#eval (fun (p : Nat × Bool) => (p.2, p.1)) (3, true)


-- 연습문제 3.5.2 · 밑을 고정하여 거듭제곱 함수 만들기
namespace PowerApplication
def power (base exponent : Nat) : Nat := base ^ exponent


def powerOfTwo : Nat → Nat := power 2
def powerOfThree : Nat → Nat := power 3

#check powerOfTwo
#check powerOfThree
#eval powerOfTwo 4            -- 16
#eval powerOfThree 4          -- 81
#eval power 2 3               -- 8
#eval (fun x => power x 2) 3  -- 9


end PowerApplication


-- 연습문제 3.5.3 · 이진 트리의 잎에 함수 적용하기
def mapTree {α β : Type} (f : α → β) :
    BinaryTree α → BinaryTree β
  | .leaf x => .leaf (f x)
  | .node l r => .node (mapTree f l) (mapTree f r)

#eval mapTree (fun n : Nat => toString n) numberTree
#eval mapTree (fun s : String => s.length) wordTree


-- 연습문제 3.5.4 · 리스트의 길이와 변환을 foldr로 표현하기
def lengthByFold {α : Type} : List α → Nat :=
  List.foldr (fun _ n => n + 1) 0

def mapByFold {α β : Type} (f : α → β) :
    List α → List β :=
  List.foldr (fun x ys => f x :: ys) []

#eval lengthByFold [true, false, true]  -- 3
#eval lengthByFold ([] : List Nat)      -- 0
#eval mapByFold (fun n : Nat => toString n) [3, 1, 4]
#eval mapByFold (fun n : Nat => toString n) []  -- []


-- 연습문제 3.5.5 · 호너의 방법으로 다항식 계산하기
def evalPoly (x : Nat) (coeffs : List Nat) : Nat :=
  List.foldr (fun a r => a + x * r) 0 coeffs

#eval evalPoly 2 [1, 2, 3]  -- 17
#eval evalPoly 3 [1, 2, 3]  -- 34
#eval evalPoly 5 []         -- 0


namespace BooleanCaseStudy


-- 연습문제 3.6.1 · 불리언 식을 만들고 평가하기
def r : BoolExpr := .var 2

def exerciseExpr : BoolExpr :=
  .disj (.conj p (.neg q)) r

def env1 (n : Nat) : Bool := n == 0
def env2 (n : Nat) : Bool := n == 0 || n == 1
def env3 (n : Nat) : Bool := n == 1 || n == 2

#eval BoolExpr.eval env1 exerciseExpr  -- true
#eval BoolExpr.eval env2 exerciseExpr  -- false
#eval BoolExpr.eval env3 exerciseExpr  -- true


-- 연습문제 3.6.2 · 불리언 식의 노드 수 세기
def BoolExpr.size : BoolExpr → Nat
  | .lit _ => 1
  | .var _ => 1
  | .neg e => 1 + BoolExpr.size e
  | .conj a b => 1 + BoolExpr.size a + BoolExpr.size b
  | .disj a b => 1 + BoolExpr.size a + BoolExpr.size b

#eval BoolExpr.size expr                      -- 7
#eval BoolExpr.size (BoolExpr.simplify expr)  -- 3


-- 연습문제 3.6.3 · 잘못된 단순화 규칙의 반례 찾기
def before : BoolExpr := .disj p (.lit true)
def after : BoolExpr := p
def allFalse : Nat → Bool := fun _ => false

#eval BoolExpr.eval allFalse before  -- true
#eval BoolExpr.eval allFalse after   -- false


end BooleanCaseStudy
