/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section03.Subsection03


def Correct {α β : Type}
    (f : α → β)
    (pre : α → Prop)
    (post : α → β → Prop) : Prop :=
  ∀ x, pre x → post x (f x)


def subtractPair (p : Nat × Nat) : Nat :=
  subtract p.1 p.2

theorem subtractPair_correct :
    Correct subtractPair
      (fun p => SubPre p.1 p.2)
      (fun p r => SubPost p.1 p.2 r) := by
  intro p h
  exact subtract_correct p.1 p.2 h


namespace Chapter08Correctness


def double (n : Nat) : Nat :=
  n + n

theorem double_correct :
    Correct double (fun _ => True)
      (fun n r => r = 2 * n) := by
  intro n _
  unfold double
  omega


end Chapter08Correctness


-- 연습문제 8.3.7 · Correct로 몫과 나머지의 정확성 표현하기
def divModPair (p : Nat × Nat) : Nat × Nat :=
  divMod p.1 p.2
