/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (P Q : Prop)

#check P        -- P : Prop
#check Q        -- Q : Prop
#check (P → Q)  -- P → Q : Prop
end


-- 연습문제 6.2.1 · 함의의 구조 파악하기
section
variable (P Q R : Prop)

#check P → Q → R
#check (P → Q) → R
#check P → (Q → R)
end
