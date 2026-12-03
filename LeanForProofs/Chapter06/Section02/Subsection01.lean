/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

section
variable (P Q : Prop)

#check P
#check Q
#check (P → Q)
end


-- 연습문제 6.2.1 · 함의의 구조 파악하기
section
variable (P Q R : Prop)

#check P → Q → R
#check (P → Q) → R
#check P → (Q → R)
end
