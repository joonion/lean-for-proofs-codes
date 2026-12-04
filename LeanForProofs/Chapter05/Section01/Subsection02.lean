/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def fiveNat : Nat := 5

#reduce 2 + 3                     -- 5
#reduce fiveNat                   -- 5
#reduce (fun x : Nat => x + 1) 4  -- 5
#reduce (5, 7).1                  -- 5


def smallIndex : Fin (2 + 3) := 3

#reduce (types := true) Fin (2 + 3)  -- Fin 5
#check (smallIndex : Fin 5)


-- 연습문제 5.1.2 · 정의적 등식 확인하기
#reduce fiveNat + 1
#reduce (fun x : Nat => x * 2) (fiveNat - 2)
#reduce (fiveNat, 8).2
