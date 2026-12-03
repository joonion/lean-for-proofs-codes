/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace Chapter08Correctness


def maxOfTwo (a b : Nat) : Nat :=
  if a ≤ b then b else a

#eval maxOfTwo 3 5
#eval maxOfTwo 7 2
#eval maxOfTwo 4 4


end Chapter08Correctness


-- 연습문제 8.1.2 · 불충분한 최댓값 명세의 반례
def maxCandidate (a b : Nat) : Nat :=
  a + b
