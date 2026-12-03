/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def identity (α : Type) (x : α) : α :=
  x

#check identity
#check identity Nat
#check identity Bool
#check identity String

#eval identity Nat 10
#eval identity Bool true
#eval identity String "Lean"


def lengthList (α : Type) : List α → Nat
  | [] => 0
  | _ :: xs => 1 + lengthList α xs

#eval lengthList Nat [10, 20, 30]
#eval lengthList String ["A", "B", "C"]
#eval lengthList Bool [true, false]


def lengthPoly {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => 1 + lengthPoly xs

#eval lengthPoly [1, 2, 3]
#eval lengthPoly ["A", "B", "C"]
#eval lengthPoly [true, false]


#eval lengthPoly (α := Nat) []
#eval lengthPoly ([] : List Nat)
#eval @lengthPoly Nat []


-- 연습문제 3.4.2 · 여러 타입의 리스트 연결하기
def appendPoly {α : Type} : List α → List α → List α
  | [], ys => sorry
  | x :: xs, ys => sorry
