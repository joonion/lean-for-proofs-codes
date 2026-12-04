/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Fin    -- Fin (n : Nat) : Type
#check Fin 0  -- Fin 0 : Type
#check Fin 1  -- Fin 1 : Type
#check Fin 3  -- Fin 3 : Type
#check Fin 5  -- Fin 5 : Type


#check List Nat       -- List Nat : Type
#check Vector Nat 3   -- Vector Nat 3 : Type
#check Vector Nat 5   -- Vector Nat 5 : Type
#check Vector Bool 3  -- Vector Bool 3 : Type


-- 연습문제 4.4.1 · 값에 의존하는 타입 읽기
#check Fin 0
#check Fin 10
#check Vector Nat 4
#check Vector Bool 4
#check Vector Nat 5
