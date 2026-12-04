/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def identity (α : Type) (x : α) : α :=
  x

#check identity         -- identity (α : Type) (x : α) : α
#check identity Nat     -- identity Nat : Nat → Nat
#check identity Bool    -- identity Bool : Bool → Bool
#check identity String  -- identity String : String → String

#eval identity Nat 10         -- 10
#eval identity Bool true      -- true
#eval identity String "Lean"  -- "Lean"


def lengthList (α : Type) : List α → Nat
  | [] => 0
  | _ :: xs => 1 + lengthList α xs

#eval lengthList Nat [10, 20, 30]        -- 3
#eval lengthList String ["A", "B", "C"]  -- 3
#eval lengthList Bool [true, false]      -- 2


def lengthPoly {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => 1 + lengthPoly xs

#eval lengthPoly [1, 2, 3]        -- 3
#eval lengthPoly ["A", "B", "C"]  -- 3
#eval lengthPoly [true, false]    -- 2


#eval lengthPoly (α := Nat) []    -- 0
#eval lengthPoly ([] : List Nat)  -- 0
#eval @lengthPoly Nat []          -- 0


-- 연습문제 3.4.2 · 여러 타입의 리스트 연결하기
def appendPoly {α : Type} : List α → List α → List α
  | [], ys => sorry
  | x :: xs, ys => sorry
