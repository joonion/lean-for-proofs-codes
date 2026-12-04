/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def width : Nat := 10
def height : Nat := 20

def larger : Nat :=
  if width ≥ height then width else height

#eval larger  -- 20


#eval if 3 == 5 then "yes" else "no"  -- "no"
#eval if 3 = 5 then "yes" else "no"   -- "no"

#check (if true then 10 else 20)
#check (if true then "yes" else "no")
#check (if true then true else false)


def branchValue : Nat :=
  if true then 10 else 20

#eval branchValue  -- 10


#eval 10 + (if 3 < 5 then 1 else 2)  -- 11
#eval
  let adjustment : Nat := if 3 < 5 then 1 else 2
  10 + adjustment


-- 연습문제 2.5.2 · 세 자연수 중 최댓값 구하기
def a : Nat := 15
def b : Nat := 27
def c : Nat := 19
