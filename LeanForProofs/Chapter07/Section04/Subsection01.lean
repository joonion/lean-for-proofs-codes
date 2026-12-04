/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check List.rec


-- 연습문제 7.4.1 · 귀납적 구조와 귀납 가정
inductive Tree3 where
  | leaf : Tree3
  | node : Tree3 → Tree3 → Tree3 → Tree3
