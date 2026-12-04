/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter09.Section02.Subsection01
import LeanForProofs.Chapter09.Section02.Subsection02
import LeanForProofs.Chapter09.Section02.Subsection03
import LeanForProofs.Chapter09.Section03.Subsection02
import LeanForProofs.Chapter09.Section03.Subsection04
import LeanForProofs.Chapter09.Section04.Subsection04
import LeanForProofs.Chapter09.Section05.Subsection04
import LeanForProofs.Chapter09.Section06.Subsection06


namespace AlgorithmCost


-- 연습문제 9.2.1 · 리스트의 합 계산 비용
def listSumCost : List Nat → Nat
  | [] => 0
  | _ :: xs => listSumCost xs + 1

#eval listSumCost []         -- 0
#eval listSumCost [3]        -- 1
#eval listSumCost [3, 7, 2]  -- 3


-- 연습문제 9.2.2 · 누산기를 사용하는 리스트 뒤집기의 비용
namespace ReverseFastCostExercise


def reverseFastCost {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => reverseFastCost xs + 1

#eval
  ([[], [1], [1, 2, 3, 4]] : List (List Nat)).map
    fun xs => (reverseSlowCost xs, reverseFastCost xs)


end ReverseFastCostExercise


-- 연습문제 9.2.3 · 최댓값과 비교 횟수 함께 구하기
def listMaxWithCost : List Nat → Nat × Nat
  | [] => (0, 0)
  | x :: xs =>
    let (m, cost) := listMaxWithCost xs
    (if x ≤ m then m else x, cost + 1)

#eval listMaxWithCost []               -- (0, 0)
#eval listMaxWithCost [3]              -- (3, 1)
#eval listMaxWithCost [3, 7, 2, 9, 5]  -- (9, 5)
#eval listMaxWithCost [5, 4, 3, 2, 1]  -- (5, 5)


-- 연습문제 9.3.1 · 리스트의 합을 구하는 덧셈 횟수 증명하기
theorem listSumCost_eq_length (xs : List Nat) :
    listSumCost xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [listSumCost, ih]


-- 연습문제 9.3.2 · 연결 방식의 뒤집기 비용 상한
theorem reverseCostBySize_le_square (n : Nat) :
    reverseCostBySize n ≤ n * n := by
  cases n with
  | zero => exact Nat.le_refl 0
  | succ n =>
    have h : n + 1 + 1 ≤ (n + 1) + (n + 1) := by omega
    have hm := Nat.mul_le_mul_left (n + 1) h
    rw [← reverseCostBySize_formula (n + 1),
      Nat.mul_add] at hm
    omega


-- 연습문제 9.3.3 · 탐색 대상이 없는 모든 리스트의 비용
theorem linearSearchCost_of_not_mem
    (target : Nat) (xs : List Nat) (h : target ∉ xs) :
    linearSearchCost target xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hhead : x ≠ target := by
      intro he
      exact h (List.mem_cons.mpr (Or.inl he.symm))
    have htail : target ∉ xs := by
      intro hm
      exact h (List.mem_cons.mpr (Or.inr hm))
    simp [linearSearchCost, hhead, ih htail]


-- 연습문제 9.4.2 · 선형 비용 함수의 점근적 상한
theorem exerciseLinear_bigO :
    BigO (fun n => 7 * n + 4) (fun n => n) := by
  unfold BigO
  refine ⟨11, by decide, 1, ?_⟩
  intro n hn
  change 7 * n + 4 ≤ 11 * n
  omega


example : BigTheta (fun n => 3 * n + 2) (fun n => n) := by
  refine ⟨linearCost_bigO, ?_⟩
  unfold BigOmega BigO
  refine ⟨1, by decide, 0, ?_⟩
  intro n _
  change n ≤ 1 * (3 * n + 2)
  omega


-- 연습문제 9.4.3 · 이차 비용 함수의 점근적 상한
theorem exerciseQuadratic_bigO :
    BigO (fun n => n * n + 5 * n + 3) (fun n => n * n) := by
  unfold BigO
  refine ⟨9, by decide, 1, ?_⟩
  intro n hn
  change n * n + 5 * n + 3 ≤ 9 * (n * n)
  have h : n ≤ n * n := by
    simpa only [Nat.mul_one] using Nat.mul_le_mul_left n hn
  have h₁ : 1 ≤ n * n := Nat.le_trans hn h
  omega


-- 연습문제 9.5.1 · 증가율이 같은 두 비용 함수 비교하기
theorem costA_bigTheta : BigTheta costA (fun n => n) := by
  constructor
  · unfold BigO
    refine ⟨8, by decide, 1, ?_⟩
    intro n hn
    change costA n ≤ 8 * n
    unfold costA
    omega
  · unfold BigOmega BigO
    refine ⟨1, by decide, 0, ?_⟩
    intro n _
    change n ≤ 1 * costA n
    unfold costA
    omega

theorem costB_bigTheta : BigTheta costB (fun n => n) := by
  constructor
  · unfold BigO
    refine ⟨3, by decide, 1, ?_⟩
    intro n hn
    change costB n ≤ 3 * n
    unfold costB
    omega
  · unfold BigOmega BigO
    refine ⟨1, by decide, 0, ?_⟩
    intro n _
    change n ≤ 1 * costB n
    unfold costB
    omega


theorem costB_lt_costA (n : Nat) : costB n < costA n := by
  unfold costA costB
  omega


-- 연습문제 9.5.2 · 길이가 2 이상일 때 뒤집기 비용의 엄격한 감소
theorem reverseCost_strictly_improved
    (n : Nat) (h : 2 ≤ n) :
    reverseFastCostBySize n < reverseCostBySize n := by
  cases n with
  | zero => omega
  | succ n =>
    have ih := reverseCost_improved n
    simp only [reverseFastCostBySize,
      reverseCostBySize] at ih ⊢
    omega

example :
    reverseFastCostBySize 0 = reverseCostBySize 0 := rfl
example :
    reverseFastCostBySize 1 = reverseCostBySize 1 := rfl


-- 연습문제 9.6.1 · 삽입 연산의 최소 비용
theorem insertCost_first
    (x y : Nat) (ys : List Nat) (h : x ≤ y) :
    insertCost x (y :: ys) = 1 := by
  simp [insertCost, h]

theorem insertCost_ge_one (x y : Nat) (ys : List Nat) :
    1 ≤ insertCost x (y :: ys) := by
  by_cases h : x ≤ y <;> simp [insertCost, h]


-- 연습문제 9.6.2 · 계산 결과와 계산 비용의 일치
theorem insertWithCost_eq (x : Nat) (xs : List Nat) :
    insertWithCost x xs =
      (insertNat x xs, insertCost x xs) := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    by_cases h : x ≤ y
    · simp [insertWithCost, insertNat, insertCost, h]
    · simp [insertWithCost, insertNat, insertCost, h, ih]

theorem insertWithCost_result (x : Nat) (xs : List Nat) :
    (insertWithCost x xs).1 = insertNat x xs := by
  rw [insertWithCost_eq]

theorem insertWithCost_cost (x : Nat) (xs : List Nat) :
    (insertWithCost x xs).2 = insertCost x xs := by
  rw [insertWithCost_eq]


theorem insertionSortWithCost_eq (xs : List Nat) :
    insertionSortWithCost xs =
      (insertionSort xs, insertionSortCost xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [insertionSortWithCost, ih, insertWithCost_eq,
      insertionSort, insertionSortCost]

theorem insertionSortWithCost_result (xs : List Nat) :
    (insertionSortWithCost xs).1 = insertionSort xs := by
  rw [insertionSortWithCost_eq]

theorem insertionSortWithCost_cost (xs : List Nat) :
    (insertionSortWithCost xs).2 =
      insertionSortCost xs := by
  rw [insertionSortWithCost_eq]


-- 연습문제 9.6.3 · 삽입 정렬의 최선의 경우 복잡도
#eval [0, 1, 4].map
  (fun n => insertionSortCost (List.replicate n 0))


theorem insertionSort_replicate_zero (n : Nat) :
    insertionSort (List.replicate n 0) =
      List.replicate n 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ, insertionSort, ih]
    cases n with
    | zero => rfl
    | succ n => simp [List.replicate_succ, insertNat]

theorem insertionSortCost_replicate (n : Nat) :
    insertionSortCost (List.replicate n 0) = n - 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.replicate_succ, insertionSortCost, ih,
      insertionSort_replicate_zero]
    cases n with
    | zero => rfl
    | succ n => simp [List.replicate_succ, insertCost]


theorem insertionSortCost_lower_bound (xs : List Nat) :
    xs.length - 1 ≤ insertionSortCost xs := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    cases xs with
    | nil => exact Nat.le_refl 0
    | cons y ys =>
      have hlen := insertionSort_length (y :: ys)
      have hi :
          1 ≤ insertCost x (insertionSort (y :: ys)) := by
        cases h : insertionSort (y :: ys) with
        | nil => simp [h] at hlen
        | cons z zs => exact insertCost_ge_one x z zs
      rw [insertionSortCost, List.length_cons]
      omega


def insertionSortBestCost (n : Nat) : Nat :=
  n - 1

theorem insertionSort_best_bigTheta :
    BigTheta insertionSortBestCost (fun n => n) := by
  constructor
  · unfold BigO
    refine ⟨1, by decide, 0, ?_⟩
    intro n _
    change n - 1 ≤ 1 * n
    omega
  · unfold BigOmega BigO
    refine ⟨2, by decide, 2, ?_⟩
    intro n hn
    change n ≤ 2 * (n - 1)
    omega


end AlgorithmCost
