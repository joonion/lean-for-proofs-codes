/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check Fin
#print Fin
#check @Fin.mk


def lastOfThree : Fin 3 :=
  ⟨2, Nat.lt_succ_self 2⟩

#eval lastOfThree.val
#check lastOfThree.isLt


#eval (5 : Fin 3)
#eval (6 : Fin 3)
#eval (7 : Fin 3)


-- 연습문제 4.7.1 · 유한 자연수 타입 활용하기
#eval (10 : Fin 3)
#eval (10 : Fin 4)
#eval (10 : Fin 5)
