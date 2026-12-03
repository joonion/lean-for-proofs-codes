/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def triangularRec : Nat → Nat
  | 0 => 0
  | n + 1 => triangularRec n + (n + 1)

#eval triangularRec 5


def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

#eval factorial 0
#eval factorial 5


-- 연습문제 2.6.7 · 거듭제곱 구하기
def power (a : Nat) : Nat → Nat
  | 0 => sorry
  | n + 1 => sorry
