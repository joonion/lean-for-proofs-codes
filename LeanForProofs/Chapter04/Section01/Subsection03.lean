/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (n : Nat)
variable (f : Nat → Bool)

#check n      -- n : Nat
#check n + 1  -- n + 1 : Nat
#check f      -- f : Nat → Bool
#check f n    -- f n : Bool
end


-- 연습문제 4.1.2 · 문맥에서 타입 판단하기
section
variable (n : Nat)
variable (f : Nat → String)
variable (g : String → Bool)

#check f n
#check g (f n)
#check fun x : Nat => g (f x)
end
