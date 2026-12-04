/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- 자연수의 제곱을 구한다.
def square (n : Nat) : Nat :=
  n * n

#check square
#print square
#eval square 5  -- 25
