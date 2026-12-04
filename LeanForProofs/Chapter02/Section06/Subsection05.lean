/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def triangularRec : Nat → Nat
  | 0 => 0
  | n + 1 => triangularRec n + (n + 1)

#eval triangularRec 5  -- 15


def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

#eval factorial 0  -- 1
#eval factorial 5  -- 120


-- 연습문제 2.6.7 · 거듭제곱 구하기
def power (a : Nat) : Nat → Nat
  | 0 => sorry
  | n + 1 => sorry
