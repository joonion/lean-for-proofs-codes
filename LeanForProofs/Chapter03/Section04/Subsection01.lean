/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def lengthNat : List Nat → Nat
  | [] => 0
  | _ :: xs => 1 + lengthNat xs

def lengthString : List String → Nat
  | [] => 0
  | _ :: xs => 1 + lengthString xs

#eval lengthNat [10, 20, 30]        -- 3
#eval lengthString ["A", "B", "C"]  -- 3


-- 연습문제 3.4.1 · 순서쌍의 두 값 바꾸기
def swapNat (p : Nat × Nat) : Nat × Nat :=
  (p.2, p.1)


def swap (α β : Type) (p : α × β) : β × α :=
  sorry
