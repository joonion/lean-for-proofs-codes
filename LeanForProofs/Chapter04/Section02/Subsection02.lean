/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Type
#check Type 0
#check Type 1
#check Type 2
#check Type 3


def T₀ : Type := Nat
def T₁ : Type 1 := Type


def T₂ : Type := Nat
#check T₂


#check List
#check List Nat
#check List Type
#check List (Type 1)


-- 연습문제 4.2.1 · 유니버스 수준 확인하기
#check Nat
#check Nat → Bool
#check Type
#check Type 2
#check List Nat
#check List Type
#check List (Type 2)
