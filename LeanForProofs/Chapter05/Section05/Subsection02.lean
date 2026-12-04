/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

example (a b c d : Nat)
    (h₁ : a = b) (h₂ : b = c) (h₃ : c = d) : a = d :=
  calc
    a = b := h₁
    b = c := h₂
    c = d := h₃


example (a b c d : Nat)
    (h₁ : a = b) (h₂ : b = c) (h₃ : c = d) : a = d :=
  calc
    a = b := h₁
    _ = c := h₂
    _ = d := h₃


example (a b c : Nat) : a + b + c = b + (a + c) :=
  calc
    a + b + c = (b + a) + c :=
      congrArg (fun x => x + c) (Nat.add_comm a b)
    _ = b + (a + c) := Nat.add_assoc b a c


example (a b c : Nat) : a + b + c = b + (a + c) := by
  calc
    a + b + c = (b + a) + c := by
      rw [Nat.add_comm a b]
    _ = b + (a + c) := by
      rw [Nat.add_assoc]


example (a b c : Nat) : a + b + c = a + c + b := by
  calc
    a + b + c = a + (b + c) := by
      rw [Nat.add_assoc]
    _ = a + (c + b) := by
      rw [Nat.add_comm b c]
    _ = a + c + b := by
      rw [Nat.add_assoc]


-- 연습문제 5.5.2 · calc를 이용하여 증명하기
example (a b : Nat) (h : a = b) : a + 1 = 1 + b := by
  sorry


-- 연습문제 5.5.3 · 재작성 증명을 단계적 증명으로 변환하기
example (a b c : Nat) : a * (b + c) = a * c + a * b := by
  rw [Nat.add_comm b c]
  rw [Nat.mul_add]
