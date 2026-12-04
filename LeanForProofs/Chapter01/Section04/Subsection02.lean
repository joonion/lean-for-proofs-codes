/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

-- 연습문제 1.4.2 · 가정을 도입하기 전후의 상태 비교하기
theorem implication_proof (P : Prop) : P → P := by
  intro h
  exact h
