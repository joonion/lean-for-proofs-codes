/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def addNat (x y : Nat) : Nat :=
  x + y

#eval addNat 3 4  -- 7


-- 연습문제 4.3.1 · 같은 값을 두 번 담는 다형적 함수 만들기
def duplicate (α : Type) (x : α) : α × α :=
  sorry
