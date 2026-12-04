/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def triangular : Nat → Nat
  | 0 => 0
  | n + 1 => triangular n + (n + 1)

#eval triangular 0  -- 0
#eval triangular 4  -- 10


#check ∀ n : Nat, 2 * triangular n = n * (n + 1)


-- 연습문제 7.1.2 · 재귀와 귀납
namespace Chapter07Square


def square : Nat → Nat
  | 0 => 0
  | n + 1 => square n + 2 * n + 1

#check ∀ n : Nat, square n = n * n


end Chapter07Square
