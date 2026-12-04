/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Nat → String             -- Nat → String : Type
#check (_n : Nat) → String      -- Nat → String : Type
#check (n : Nat) → Fin (n + 1)  -- Type


section
variable (f : (n : Nat) → Fin (n + 1))
#check f    -- f : (n : Nat) → Fin (n + 1)
#check f 0  -- f 0 : Fin (0 + 1)
#check f 3  -- f 3 : Fin (3 + 1)
#check f 5  -- f 5 : Fin (5 + 1)

#reduce (types := true) Fin (3 + 1)  -- Fin 4
#check (f 3 : Fin 4)                 -- f 3 : Fin (3 + 1)
end


-- 연습문제 4.4.3 · 의존 함수 적용의 타입 판단하기
section
variable (f : (n : Nat) → Fin (n + 2))
variable (g : (n : Nat) → Vector Bool n)
#check f 0
#check f 3
#check g 2
#check g 5
end
