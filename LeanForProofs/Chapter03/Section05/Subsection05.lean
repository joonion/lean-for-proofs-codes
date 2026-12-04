/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def double (n : Nat) : Nat := n * 2
private def square (n : Nat) : Nat := n * n


def doubleList : List Nat → List Nat
  | [] => []
  | x :: xs => double x :: doubleList xs

def squareList : List Nat → List Nat
  | [] => []
  | x :: xs => square x :: squareList xs


def mapList {α β : Type} (f : α → β) : List α → List β
  | [] => []
  | x :: xs => f x :: mapList f xs

#eval mapList double [1, 2, 3, 4]  -- [2, 4, 6, 8]
#eval mapList square [1, 2, 3, 4]  -- [1, 4, 9, 16]
#eval mapList (fun n : Nat => toString n) [1, 2, 3]


#check @List.map
#eval List.map square [1, 2, 3, 4]  -- [1, 4, 9, 16]
#eval [1, 2, 3, 4].map square       -- [1, 4, 9, 16]


def isEven (n : Nat) : Bool :=
  n % 2 == 0

def evenList : List Nat → List Nat
  | [] => []
  | x :: xs =>
    if isEven x then x :: evenList xs else evenList xs

def filterList {α : Type} (p : α → Bool) : List α → List α
  | [] => []
  | x :: xs =>
    if p x then x :: filterList p xs else filterList p xs

#eval filterList isEven [1, 2, 3, 4, 5, 6]   -- [2, 4, 6]
#eval List.filter isEven [1, 2, 3, 4, 5, 6]  -- [2, 4, 6]


def sumList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumList xs

def productList : List Nat → Nat
  | [] => 1
  | x :: xs => x * productList xs


def foldRight {α β : Type} (f : α → β → β) (init : β) :
    List α → β
  | [] => init
  | x :: xs => f x (foldRight f init xs)

#eval foldRight (· + ·) 0 [1, 2, 3, 4]  -- 10
#eval foldRight (· * ·) 1 [1, 2, 3, 4]  -- 24


def foldLeft {α β : Type} (f : β → α → β) (acc : β) :
    List α → β
  | [] => acc
  | x :: xs => foldLeft f (f acc x) xs

#eval foldLeft (· + ·) 0 [1, 2, 3, 4]  -- 10


#eval List.foldr (fun x y : Int => x - y) 0 [1, 2, 3]  -- 2
#eval List.foldl (fun x y : Int => x - y) 0 [1, 2, 3]  -- -6


-- 연습문제 3.5.4 · 리스트의 길이와 변환을 foldr로 표현하기
def lengthByFold {α : Type} : List α → Nat :=
  sorry

def mapByFold {α β : Type} (f : α → β) :
    List α → List β :=
  sorry
