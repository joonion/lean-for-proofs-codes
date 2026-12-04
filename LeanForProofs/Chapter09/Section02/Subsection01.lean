/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace AlgorithmCost


def listLength {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => 1 + listLength xs

def listLengthCost {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => 1 + listLengthCost xs

#eval listLength [10, 20, 30, 40]      -- 4
#eval listLengthCost [10, 20, 30, 40]  -- 4


-- 연습문제 9.2.1 · 리스트의 합 계산 비용
def listSum : List Nat → Nat
  | [] => 0
  | x :: xs => x + listSum xs


end AlgorithmCost
