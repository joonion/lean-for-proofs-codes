/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter06.Section06.Subsection02
import LeanForProofs.Chapter06.Section08.Subsection03


-- 연습문제 6.1.1 · 명제와 증명 구분하기
#check (2 + 3)            -- 2 + 3 : Nat
#check (2 + 3 = 5)        -- 2 + 3 = 5 : Prop
#check (2 + 3 = 6)        -- 2 + 3 = 6 : Prop
#check (rfl : 2 + 3 = 5)  -- rfl : 2 + 3 = 2 + 3


-- 연습문제 6.1.2 · 가정과 목표 파악하기
example (P Q : Prop) (_hp : P) (hq : Q) : Q := by
  exact hq


-- 연습문제 6.1.3 · 논리적 추론 수행하기
example (P Q R : Prop) (hp : P)
    (hpq : P → Q) (hqr : Q → R) : R := by
  have hq : Q := hpq hp
  exact hqr hq


-- 연습문제 6.2.2 · 함의의 도입과 제거
example (P Q : Prop) : P → Q → P :=
  fun hp _ => hp

example (P Q : Prop) : P → Q → P := by
  intro hp hq
  exact hp


-- 연습문제 6.2.3 · 직접 증명
example (a b c : Nat) : a = b → c * a = c * b := by
  intro h
  rw [h]


-- 연습문제 6.2.4 · 중간 명제를 이용한 증명
example (P Q R S : Prop)
    (hpq : P → Q) (hqr : Q → R) (hrs : R → S) : P → S := by
  intro hp
  have hq : Q := hpq hp
  have hr : R := hqr hq
  exact hrs hr


example (P Q R S : Prop)
    (hpq : P → Q) (hqr : Q → R) (hrs : R → S) : P → S := by
  intro hp
  apply hrs
  apply hqr
  apply hpq
  exact hp


-- 연습문제 6.3.1 · 논리곱의 구성과 분해
example (P Q R : Prop) : (P ∧ Q) ∧ R → P ∧ R := by
  intro h
  exact ⟨h.left.left, h.right⟩


-- 연습문제 6.3.2 · 논리합의 도입
example (P Q R : Prop) : Q → P ∨ (Q ∨ R) := by
  intro hq
  right
  left
  exact hq


-- 연습문제 6.3.3 · 경우 분석
example (P Q R : Prop) (h : P ∨ Q)
    (hp : P → R) (hq : Q → R) : R ∨ P := by
  cases h with
  | inl hP => exact Or.inl (hp hP)
  | inr hQ => exact Or.inl (hq hQ)


-- 연습문제 6.3.4 · 논리적 동치의 증명
example (P Q : Prop) : P ∨ Q ↔ Q ∨ P := by
  constructor
  · intro h
    rcases h with hp | hq
    · exact Or.inr hp
    · exact Or.inl hq
  · intro h
    rcases h with hq | hp
    · exact Or.inr hq
    · exact Or.inl hp


-- 연습문제 6.3.5 · 논리곱의 결합법칙
example (P Q R : Prop) : (P ∧ Q) ∧ R ↔ P ∧ (Q ∧ R) := by
  constructor
  · intro h
    rcases h with ⟨⟨hp, hq⟩, hr⟩
    exact ⟨hp, ⟨hq, hr⟩⟩
  · intro h
    rcases h with ⟨hp, ⟨hq, hr⟩⟩
    exact ⟨⟨hp, hq⟩, hr⟩


-- 연습문제 6.3.6 · 논리합의 분배법칙
example (P Q R : Prop) :
    P ∨ (Q ∧ R) ↔ (P ∨ Q) ∧ (P ∨ R) := by
  constructor
  · intro h
    cases h with
    | inl hp => exact ⟨Or.inl hp, Or.inl hp⟩
    | inr hqr => exact ⟨Or.inr hqr.left, Or.inr hqr.right⟩
  · intro h
    rcases h with ⟨hpq, hpr⟩
    cases hpq with
    | inl hp => exact Or.inl hp
    | inr hq =>
      cases hpr with
      | inl hp => exact Or.inl hp
      | inr hr => exact Or.inr ⟨hq, hr⟩


-- 연습문제 6.4.1 · 참을 나타내는 명제의 증명
example (P : Prop) : P ∧ True ↔ P := by
  constructor
  · intro h
    exact h.left
  · intro hp
    exact ⟨hp, True.intro⟩


-- 연습문제 6.4.2 · 부정 명제의 증명
example (P : Prop) : ¬ (P ∧ ¬ P) := by
  intro h
  exact h.right h.left


-- 연습문제 6.4.3 · 모순을 이용한 추론
example (P Q R : Prop) (hp : P)
    (hpq : P → Q) (hnq : ¬ Q) : R := by
  have hq : Q := hpq hp
  exact False.elim (hnq hq)

example (P Q R : Prop) (hp : P)
    (hpq : P → Q) (hnq : ¬ Q) : R := by
  have hq : Q := hpq hp
  exfalso
  exact hnq hq


-- 연습문제 6.4.4 · 대우의 활용
example (P Q R : Prop) (hpq : P → Q)
    (hqr : Q → R) : ¬ R → ¬ P := by
  intro hnr hp
  have hq : Q := hpq hp
  have hr : R := hqr hq
  exact hnr hr


-- 연습문제 6.5.1 · 술어와 전칭 명제의 표현
def LessThanTen (n : Nat) : Prop := n < 10

#check LessThanTen 5  -- LessThanTen 5 : Prop
#check (∀ n : Nat, LessThanTen n)
#check (∀ n : Nat, LessThanTen n → n < 11)


-- 연습문제 6.5.2 · 전칭 명제의 도입과 제거
example (P Q : Nat → Prop) (hp : ∀ n, P n)
    (hpq : ∀ n, P n → Q n) : ∀ n, Q n :=
  fun n => hpq n (hp n)

example (P Q : Nat → Prop) (hp : ∀ n, P n)
    (hpq : ∀ n, P n → Q n) : ∀ n, Q n := by
  intro n
  exact hpq n (hp n)


-- 연습문제 6.5.3 · 일반적인 성질의 증명
example (α : Type) (P Q : α → Prop) :
    (∀ x, P x → Q x) →
    (∀ x, ¬ Q x) →
    (∀ x, ¬ P x) := by
  intro hpq hnq x hp
  have hq : Q x := hpq x hp
  exact hnq x hq


-- 연습문제 6.6.1 · 존재 명제의 표현
#check (∃ n : Nat, n * n = 9)     -- ∃ n, n * n = 9 : Prop
#check (∃ a b : Nat, a + b = 10)
#check (∃ n : Nat, n < 0)         -- ∃ n, n < 0 : Prop
#check (∀ n : Nat, ∃ m : Nat, n < m)


-- 연습문제 6.6.2 · 존재의 증인을 이용한 증명
example : EvenN 12 := ⟨6, rfl⟩

example : EvenN 12 := by
  refine ⟨6, ?_⟩
  rfl

example : OddN 15 := ⟨7, rfl⟩

example : OddN 15 := by
  refine ⟨7, ?_⟩
  rfl


-- 연습문제 6.6.3 · 존재 명제의 도입과 제거
example (a b : Nat)
    (ha : OddN a) (hb : OddN b) : EvenN (a + b) := by
  rcases ha with ⟨k, hk⟩
  rcases hb with ⟨l, hl⟩
  refine ⟨k + l + 1, ?_⟩
  calc
    a + b = (2 * k + 1) + (2 * l + 1) := by rw [hk, hl]
    _ = 2 * k + (1 + (2 * l + 1)) :=
      Nat.add_assoc (2 * k) 1 (2 * l + 1)
    _ = 2 * k + (2 * l + (1 + 1)) := by
      rw [Nat.add_left_comm 1 (2 * l) 1]
    _ = (2 * k + 2 * l) + (1 + 1) :=
      (Nat.add_assoc (2 * k) (2 * l) (1 + 1)).symm
    _ = 2 * (k + l + 1) := by
      rw [Nat.mul_add 2 (k + l) 1, Nat.mul_add 2 k l]


-- 연습문제 6.6.4 · 복합 명제의 증명
example (α : Type) (P Q : α → Prop) :
    (∃ x, P x ∧ Q x) → (∃ x, P x) ∧ (∃ x, Q x) := by
  intro h
  rcases h with ⟨x, hx⟩
  exact ⟨⟨x, hx.left⟩, ⟨x, hx.right⟩⟩


-- 연습문제 6.7.1 · 구성적 증명
theorem notAndNeg (P : Prop) : ¬ (P ∧ ¬ P) := by
  intro h
  exact h.right h.left

#print axioms notAndNeg


-- 연습문제 6.7.2 · 배중률의 활용
example (P Q : Prop) : (P → Q) → ¬ P ∨ Q := by
  intro hpq
  cases Classical.em P with
  | inl hp => exact Or.inr (hpq hp)
  | inr hnp => exact Or.inl hnp

example (P Q : Prop) : (P → Q) → ¬ P ∨ Q := by
  intro hpq
  classical
  by_cases hp : P
  · exact Or.inr (hpq hp)
  · exact Or.inl hp


-- 연습문제 6.7.3 · 드모르간 법칙
theorem deMorganOr (P Q : Prop) :
    ¬ (P ∨ Q) ↔ ¬ P ∧ ¬ Q := by
  constructor
  · intro h
    exact ⟨fun hp => h (Or.inl hp), fun hq => h (Or.inr hq)⟩
  · intro h hpq
    cases hpq with
    | inl hp => exact h.left hp
    | inr hq => exact h.right hq

theorem deMorganAnd (P Q : Prop) :
    ¬ (P ∧ Q) ↔ ¬ P ∨ ¬ Q := by
  constructor
  · intro h
    cases Classical.em P with
    | inl hp => exact Or.inr (fun hq => h ⟨hp, hq⟩)
    | inr hnp => exact Or.inl hnp
  · intro h hpq
    cases h with
    | inl hnp => exact hnp hpq.left
    | inr hnq => exact hnq hpq.right

#print axioms deMorganOr
#print axioms deMorganAnd


-- 연습문제 6.7.4 · 고전적 존재 증명
example (α : Type) (P : α → Prop) :
    ¬ (∀ x, P x) → ∃ x, ¬ P x := by
  intro h
  apply Classical.byContradiction
  intro hne
  apply h
  intro x
  apply Classical.byContradiction
  intro hnx
  exact hne ⟨x, hnx⟩


-- 연습문제 6.8.1 · 명제와 계산 결과 구분하기
#eval (5 == 5)         -- true
#eval decide (3 < 7)   -- true
#eval (true && false)  -- false


-- 연습문제 6.8.2 · 계산을 이용한 증명
example : 3 * 4 = 12 := by decide

example : 3 * 4 ≠ 13 := by decide

example : 2 < 5 ∧ 7 ≠ 9 := by decide

example (P Q : Prop) [Decidable P] [Decidable Q] :
    decide (P ∧ Q) = true ↔ P ∧ Q := by
  constructor
  · exact of_decide_eq_true
  · exact decide_eq_true


-- 연습문제 6.8.3 · 불리언 함수의 정확성 증명
def OutsideRange (n : Nat) : Prop :=
  n ≤ 5 ∨ 15 ≤ n

def isOutsideRange (n : Nat) : Bool :=
  decide (n ≤ 5) || decide (15 ≤ n)

theorem isOutsideRangeCorrect (n : Nat) :
    isOutsideRange n = true ↔ OutsideRange n := by
  change decide (n ≤ 5 ∨ 15 ≤ n) = true ↔
    (n ≤ 5 ∨ 15 ≤ n)
  exact decideCorrect (n ≤ 5 ∨ 15 ≤ n)

#eval isOutsideRange 4   -- true
#eval isOutsideRange 5   -- true
#eval isOutsideRange 6   -- false
#eval isOutsideRange 14  -- false
#eval isOutsideRange 15  -- true
#eval isOutsideRange 16  -- true
