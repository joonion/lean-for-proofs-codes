/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (n : Nat)
variable (f : Nat → Bool)

#check n
#check n + 1
#check f
#check f n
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
