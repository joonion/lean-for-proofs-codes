/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def doubleNat (n : Nat) : Nat :=
  n + n

example (n : Nat) : doubleNat n = n + n := by
  rfl


example (n : Nat) : doubleNat n = n + n := by
  unfold doubleNat
  rfl


example (n : Nat) : doubleNat n = n + n := by
  change n + n = n + n
  rfl


-- 연습문제 5.2.4 · 함수 정의 전개하기
def squareNat (n : Nat) : Nat :=
  n * n
