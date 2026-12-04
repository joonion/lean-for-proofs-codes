/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter07.Section01.Subsection03
import LeanForProofs.Chapter07.Section02.Subsection03
import LeanForProofs.Chapter07.Section03.Subsection01
import LeanForProofs.Chapter07.Section03.Subsection02
import LeanForProofs.Chapter07.Section03.Subsection04
import LeanForProofs.Chapter07.Section04.Subsection01
import LeanForProofs.Chapter07.Section04.Subsection02
import LeanForProofs.Chapter07.Section04.Subsection03
import LeanForProofs.Chapter07.Section04.Subsection04
import LeanForProofs.Chapter07.Section05.Subsection03
import LeanForProofs.Chapter07.Section05.Subsection04
import LeanForProofs.Chapter07.Section06.Subsection03
import LeanForProofs.Chapter07.Section07.Subsection03


namespace Chapter07Solutions


-- 연습문제 7.1.2 · 재귀와 귀납
open Chapter07Square


#check (square 0 = 0 * 0)  -- square 0 = 0 * 0 : Prop

section
variable (n : Nat)

#check (square n = n * n)  -- square n = n * n : Prop
#check (square (n + 1) = (n + 1) * (n + 1))
end


-- 연습문제 7.2.1 · 귀납 증명의 문법
example (n : Nat) : 0 + n = n := by
  induction n
  case zero =>
    rfl
  case succ n ih =>
    rw [Nat.add_succ, ih]


-- 연습문제 7.2.2 · 계산과 귀납 증명
example (n : Nat) : n + 0 = n := by
  rfl

example (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.add_succ]
    rw [ih]


-- 연습문제 7.2.3 · 0과 자연수의 곱
#check Nat.mul_zero  -- Nat.mul_zero (n : Nat) : n * 0 = 0
#check Nat.mul_succ

theorem zeroMul (n : Nat) : 0 * n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.mul_succ, ih]

#print axioms Chapter07Solutions.zeroMul


-- 연습문제 7.2.4 · 1과 자연수의 곱
theorem oneMul (n : Nat) : 1 * n = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.mul_succ, ih]


-- 연습문제 7.2.5 · 곱셈의 분배법칙
theorem mulAdd (m n k : Nat) :
    m * (n + k) = m * n + m * k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Nat.add_succ n k]
    rw [Nat.mul_succ m (n + k), Nat.mul_succ m k]
    rw [ih, addAssoc]


-- 연습문제 7.3.1 · 자연수의 세 배
theorem tripleRecEq (n : Nat) :
    tripleRec n = 3 * n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [tripleRec, Nat.mul_succ, ih]


-- 연습문제 7.3.2 · 2의 거듭제곱
theorem powerTwoPos (n : Nat) : 0 < powerTwo n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [powerTwo]
    exact Nat.mul_pos (by decide) ih


-- 연습문제 7.3.3 · 홀수의 합
theorem squareEq (n : Nat) : square n = n * n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [square, ih]
    calc
      n * n + 2 * n + 1 = n * n + (n + n) + 1 := by
        rw [Nat.mul_comm 2 n, Nat.mul_succ, Nat.mul_one]
      _ = (n * n + n) + (n + 1) := by
        rw [← addAssoc (n * n) n n]
        rw [addAssoc (n * n + n) n 1]
      _ = (n + 1) * (n + 1) := by
        rw [Nat.mul_add, Nat.mul_one, Nat.add_mul,
          Nat.one_mul]


-- 연습문제 7.3.4 · 짝수의 합
theorem evenSumTriangular (n : Nat) :
    evenSum n = 2 * triangular n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [evenSum, triangular]
    rw [Nat.mul_add 2 (triangular n) (n + 1)]
    rw [ih]

theorem evenSumFormula (n : Nat) :
    evenSum n = n * (n + 1) := by
  calc
    evenSum n = 2 * triangular n := evenSumTriangular n
    _ = n * (n + 1) := triangularFormula n


-- 연습문제 7.4.1 · 귀납적 구조와 귀납 가정
example (P : Tree3 → Prop) (hLeaf : P .leaf)
    (hNode : ∀ l m r : Tree3,
      P l → P m → P r → P (.node l m r))
    (t : Tree3) : P t := by
  induction t with
  | leaf => exact hLeaf
  | node l m r ihL ihM ihR =>
    exact hNode l m r ihL ihM ihR


-- 연습문제 7.4.2 · 리스트 연결의 결합법칙
theorem appendAssoc {α : Type} (xs ys zs : List α) :
    (xs ++ ys) ++ zs = xs ++ (ys ++ zs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.cons_append, ih]


-- 연습문제 7.4.3 · 리스트 역순의 두 번 적용
theorem reverseAppend {α : Type} (xs ys : List α) :
    revRec (xs ++ ys) = revRec ys ++ revRec xs := by
  induction xs with
  | nil => simp only [List.nil_append, revRec, appendNil]
  | cons x xs ih =>
    simp only [List.cons_append, revRec, ih, appendAssoc]

theorem reverseReverse {α : Type} (xs : List α) :
    revRec (revRec xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [revRec, reverseAppend, ih]
    rfl


-- 연습문제 7.4.4 · 이진 트리의 높이 보존
theorem mirrorHeight {α : Type} (t : BinTree α) :
    (mirror t).height = t.height := by
  induction t with
  | leaf => rfl
  | node l x r ihL ihR =>
    simp only [mirror, BinTree.height, ihL, ihR]
    rw [Nat.max_comm r.height l.height]


-- 연습문제 7.4.5 · 논리식의 부정 제거
theorem eraseNegCount (p : Formula) :
    p.eraseNeg.negCount = 0 := by
  induction p with
  | lit b => rfl
  | var n => rfl
  | neg p ih => exact ih
  | conj p q ihP ihQ =>
    simp only [Formula.eraseNeg, Formula.negCount,
      ihP, ihQ, Nat.add_zero]


-- 연습문제 7.5.2 · 리스트의 길이
theorem lengthAccGeneral {α : Type}
    (xs : List α) (acc : Nat) :
    lengthAcc xs acc = acc + xs.length := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    simp only [lengthAcc, ih, List.length_cons]
    rw [addAssoc, addComm 1 xs.length]

theorem lengthAccEq {α : Type} (xs : List α) :
    lengthAcc xs 0 = xs.length := by
  rw [lengthAccGeneral, zeroAdd]


-- 연습문제 7.5.3 · 누적 리스트의 길이
theorem revAccLength {α : Type} (xs acc : List α) :
    (revAcc xs acc).length = xs.length + acc.length := by
  induction xs generalizing acc with
  | nil => exact (zeroAdd acc.length).symm
  | cons x xs ih =>
    simp only [revAcc, ih, List.length_cons]
    rw [← addAssoc xs.length acc.length 1]
    exact Nat.add_right_comm xs.length acc.length 1


example {α : Type} (xs acc : List α) :
    (revAcc xs acc).length = xs.length + acc.length := by
  rw [revAccGeneral, appendLength, reverseLength]


-- 연습문제 7.5.4 · 누적 매개변수를 이용한 팩토리얼
theorem factorialAccGeneral (n acc : Nat) :
    factorialAcc n acc = acc * factorial n := by
  induction n generalizing acc with
  | zero => simp only [factorialAcc, factorial, Nat.mul_one]
  | succ n ih =>
    simp only [factorialAcc, factorial, ih, Nat.mul_assoc]

theorem factorialAccEq (n : Nat) :
    factorialAcc n 1 = factorial n := by
  rw [factorialAccGeneral, Nat.one_mul]


-- 연습문제 7.6.1 · 두 귀납법의 관계
theorem strongInductionFromNatRec (P : Nat → Prop)
    (step : ∀ n : Nat,
      (∀ m : Nat, m < n → P m) → P n)
    (n : Nat) : P n := by
  have allUpTo (k : Nat) : ∀ m : Nat, m ≤ k → P m := by
    induction k with
    | zero =>
      intro m hm
      rw [Nat.eq_zero_of_le_zero hm]
      exact step 0 (fun j hj => (Nat.not_lt_zero j hj).elim)
    | succ k ih =>
      intro m hm
      cases Nat.lt_or_ge k m with
      | inl h =>
        rw [Nat.le_antisymm hm (Nat.succ_le_of_lt h)]
        apply step (k + 1)
        intro j hj
        exact ih j (Nat.le_of_lt_succ hj)
      | inr h => exact ih m h
  exact allUpTo n n (Nat.le_refl n)


-- 연습문제 7.6.2 · 피보나치 수의 양수 성질
theorem fibPos (n : Nat) :
    0 < n → 0 < fib n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ k =>
        intro _
        have h : 0 < fib (k + 1) :=
          ih (k + 1) (by omega) (Nat.succ_pos k)
        rw [fib]
        omega


-- 연습문제 7.6.3 · 절반 크기의 문제에 대한 귀납 증명
theorem halfInduction (P : Nat → Prop)
    (h₀ : P 0)
    (hstep : ∀ n : Nat, 0 < n → P (n / 2) → P n)
    (n : Nat) : P n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => exact h₀
    | succ k =>
      have hpos : 0 < k + 1 := Nat.succ_pos k
      have hlt : (k + 1) / 2 < k + 1 :=
        Nat.div_lt_self hpos (by decide)
      exact hstep (k + 1) hpos (ih ((k + 1) / 2) hlt)


-- 연습문제 7.7.1 · 피보나치 함수의 양수 성질
theorem fibPosFun (n : Nat) :
    0 < n → 0 < fib n := by
  fun_induction fib n with
  | case1 => decide
  | case2 => decide
  | case3 k ih₁ ih₀ =>
    intro _
    have h : 0 < fib (k + 1) := ih₁ (Nat.succ_pos k)
    omega


-- 연습문제 7.7.2 · 리스트에서 첫 번째 0까지의 길이
theorem countUntilZeroLeLength (xs : List Nat) :
    countUntilZero xs ≤ xs.length := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    by_cases h : x = 0
    · simp only [countUntilZero, ite_eq_left h, Nat.zero_le]
    · simp only [countUntilZero, ite_eq_right h,
        List.length_cons]
      rw [Nat.add_comm 1]
      exact Nat.add_le_add_right ih 1


#check countUntilZero.induct

theorem countUntilZeroLeLengthFun (xs : List Nat) :
    countUntilZero xs ≤ xs.length := by
  fun_induction countUntilZero xs with
  | case1 => decide
  | case2 xs => exact Nat.zero_le _
  | case3 x xs h ih =>
    rw [List.length_cons, Nat.add_comm 1]
    exact Nat.add_le_add_right ih 1


end Chapter07Solutions
