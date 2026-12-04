/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter01.Section03.Subsection01


-- 연습문제 1.3.1 · 중간 약수가 없다는 조건 적기
def isPrime' (n : Nat) : Prop :=
  n > 1 ∧ ¬ (∃ d : Nat,
    d ∣ n ∧ 1 < d ∧ d < n)

#check isPrime'


-- 연습문제 1.3.2 · 모든 소수가 2 이상이라는 명제 적기
#check ∀ n : Nat, isPrime n → n ≥ 2
