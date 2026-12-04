/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section01.Subsection02
import LeanForProofs.Chapter08.Section02.Subsection02
import LeanForProofs.Chapter08.Section02.Subsection03
import LeanForProofs.Chapter08.Section02.Subsection04
import LeanForProofs.Chapter08.Section03.Subsection04
import LeanForProofs.Chapter08.Section04.Subsection01
import LeanForProofs.Chapter08.Section04.Subsection04
import LeanForProofs.Chapter08.Section05.Subsection04
import LeanForProofs.Chapter08.Section06.Subsection06
import LeanForProofs.Chapter08.Section07.Subsection05


open Chapter08Correctness


-- 연습문제 8.1.2 · 불충분한 최댓값 명세의 반례
example (a b : Nat) :
    a ≤ maxCandidate a b ∧ b ≤ maxCandidate a b := by
  unfold maxCandidate
  omega

#eval maxCandidate 2 4  -- 6
#eval maxOfTwo 2 4      -- 4


-- 연습문제 8.1.3 · 잘못된 프로그램의 반례 찾기
#eval maxOfTwoWrong 1 0  -- 0
#eval maxOfTwo 1 0       -- 1


-- 연습문제 8.1.4 · 정수 절댓값 함수의 정확성
theorem absInt_correct (x : Int) :
    0 ≤ absInt x ∧ (absInt x = x ∨ absInt x = -x) := by
  unfold absInt
  split
  · omega
  · omega


-- 연습문제 8.2.1 · 두 자연수의 최솟값 명세 작성
def MinSpec (a b r : Nat) : Prop :=
  r ≤ a ∧ r ≤ b ∧ (r = a ∨ r = b)

theorem min_satisfies_spec (a b : Nat) :
    MinSpec a b (min a b) := by
  unfold MinSpec
  rw [Nat.min_def]
  split
  · omega
  · omega


-- 연습문제 8.2.2 · 자연수 제곱합의 함수적 명세
def sumSquaresSpec (n : Nat) : Nat :=
  n * (n + 1) * (2 * n + 1) / 6

#check ∀ n : Nat, sumSquares n = sumSquaresSpec n

#guard sumSquares 0 == 0 && sumSquaresSpec 0 == 0
#guard sumSquares 1 == 1 && sumSquaresSpec 1 == 1
#guard sumSquares 4 == 30 && sumSquaresSpec 4 == 30


-- 연습문제 8.2.3 · 두 자연수의 차의 절댓값 명세
def AbsDiffSpec (a b r : Nat) : Prop :=
  a + r = b ∨ b + r = a

example : AbsDiffSpec 3 7 4 := by
  unfold AbsDiffSpec
  decide

example : AbsDiffSpec 7 3 4 := by
  unfold AbsDiffSpec
  decide


-- 연습문제 8.2.5 · 불충분한 최솟값 명세의 반례
def minCandidate (_ _ : Nat) : Nat :=
  0

example (a b : Nat) :
    minCandidate a b ≤ a ∧ minCandidate a b ≤ b :=
  ⟨Nat.zero_le a, Nat.zero_le b⟩

example : ¬ MinSpec 3 5 (minCandidate 3 5) := by
  unfold MinSpec minCandidate
  decide


-- 연습문제 8.2.6 · 정렬 프로그램의 불충분한 명세
theorem badSort_satisfies_weak_spec (xs : List Nat) :
    WeakSortSpec xs (badSort xs) :=
  List.Pairwise.nil


-- 연습문제 8.2.7 · 함수적 명세를 관계적 명세로 바꾸기
def SpecGraph {α β : Type} (spec : α → β)
    (x : α) (r : β) : Prop :=
  r = spec x

example {α β : Type} (f spec : α → β) :
    (∀ x, f x = spec x) ↔
    (∀ x, SpecGraph spec x (f x)) :=
  Iff.rfl


-- 연습문제 8.3.1 · 범위 명세의 사전조건
theorem betweenPre_iff_has_result (a b : Nat) :
    BetweenPre a b ↔ (∃ r : Nat, BetweenSpec a b r) :=
  (betweenSpec_has_result a b).symm


-- 연습문제 8.3.3 · 사전조건이 없는 뺄셈 정리의 반례
example : ¬ SubPost 2 5 (subtract 2 5) := by
  unfold SubPost subtract
  decide


-- 연습문제 8.3.4 · 짝수의 절반을 구하는 함수
def HalfPre (n : Nat) : Prop :=
  n % 2 = 0

def HalfPost (n r : Nat) : Prop :=
  2 * r = n

theorem half_correct (n : Nat) (h : HalfPre n) :
    HalfPost n (half n) := by
  unfold HalfPre at h
  unfold HalfPost half
  have hdiv := Nat.div_add_mod n 2
  rw [h, Nat.add_zero] at hdiv
  exact hdiv


-- 연습문제 8.3.5 · 리스트의 첫 번째 원소 명세
def HeadPre (xs : List Nat) : Prop :=
  xs ≠ []

def HeadPost (xs : List Nat) (r : Nat) : Prop :=
  ∃ rest : List Nat, xs = r :: rest

theorem firstOrZero_correct (xs : List Nat)
    (h : HeadPre xs) : HeadPost xs (firstOrZero xs) := by
  cases xs with
  | nil => exact False.elim (h rfl)
  | cons x rest => exact ⟨rest, rfl⟩


-- 연습문제 8.3.7 · Correct로 몫과 나머지의 정확성 표현하기
theorem divModPair_correct :
    Correct divModPair
      (fun p => DivPre p.1 p.2)
      (fun p qr => DivPost p.1 p.2 qr.1 qr.2) := by
  intro p h
  exact divMod_correct p.1 p.2 h


-- 연습문제 8.4.1 · 두 자연수 덧셈 함수의 동등성
theorem addByRecursion_correct (a b : Nat) :
    addByRecursion a b = a + b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    rw [addByRecursion, Nat.add_succ, ih]


-- 연습문제 8.4.2 · 두 최댓값 구현의 동등성
theorem maxFromRight_eq_maxOfTwo (a b : Nat) :
    maxFromRight a b = maxOfTwo a b := by
  unfold maxFromRight maxOfTwo
  split <;> split <;> omega


-- 연습문제 8.4.3 · 누산기로 두 리스트의 길이 세기
theorem lengthAcc_matches_length {α : Type} (xs : List α)
    (acc : Nat) : lengthAcc xs acc = acc + xs.length := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    simp only [lengthAcc, ih, List.length_cons]
    rw [Nat.add_assoc, Nat.add_comm 1]

theorem lengthAcc_eq_append_length {α : Type}
    (xs ys : List α) :
    lengthAcc xs ys.length = (ys ++ xs).length := by
  rw [lengthAcc_matches_length, List.length_append]


-- 연습문제 8.4.4 · 누산기를 이용한 리스트의 원소 합
theorem sumAux_correct (xs : List Nat) (acc : Nat) :
    sumAux xs acc = acc + sumSlow xs := by
  induction xs generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    rw [sumAux, sumSlow, ih (acc + x), Nat.add_assoc]

theorem sum_correct (xs : List Nat) :
    sumFast xs = sumSlow xs := by
  unfold sumFast
  rw [sumAux_correct, Nat.zero_add]


-- 연습문제 8.4.5 · 리스트 연결 함수의 동등성
theorem appendRec_correct {α : Type} (xs ys : List α) :
    appendRec xs ys = xs ++ ys := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [appendRec, List.cons_append, ih]


-- 연습문제 8.4.6 · 리스트를 두 번 뒤집는 함수의 정확성
theorem reverseFast_twice {α : Type} (xs : List α) :
    reverseFast (reverseFast xs) = xs := by
  simp only [reverseFast_eq_reverse, List.reverse_reverse]


-- 연습문제 8.4.7 · 동등성을 이용한 길이 보존의 증명
theorem reverseSlow_length {α : Type} :
    Correct (@reverseSlow α) (fun _ => True)
      (fun xs ys => ys.length = xs.length) := by
  intro xs _
  rw [reverseSlow_eq_reverse, List.length_reverse]

theorem reverseFast_length {α : Type} :
    Correct (@reverseFast α) (fun _ => True)
      (fun xs ys => ys.length = xs.length) := by
  apply correct_of_equiv reverseSlow reverseFast
  · exact reverseSlow_length
  · intro xs _
    exact reverse_correct xs


-- 연습문제 8.5.1 · 선형 탐색의 실행 과정 추적
#guard linearSearch 2 [4, 7, 2, 9, 5] == true
#guard linearSearch 6 [4, 7, 2, 9, 5] == false


-- 연습문제 8.5.2 · 항상 성공하는 탐색의 완전성
theorem searchAlwaysTrue_complete
    (target : Nat) (xs : List Nat) :
    target ∈ xs → searchAlwaysTrue target xs = true := by
  intro _
  rfl

example : ¬ SearchSpec 6 [] (searchAlwaysTrue 6 []) := by
  simp [SearchSpec, searchAlwaysTrue]


-- 연습문제 8.5.3 · 항상 실패하는 탐색의 건전성
theorem searchAlwaysFalse_sound
    (target : Nat) (xs : List Nat) :
    searchAlwaysFalse target xs = true → target ∈ xs := by
  simp [searchAlwaysFalse]

example : ¬ SearchSpec 7 [7] (searchAlwaysFalse 7 [7]) := by
  simp [SearchSpec, searchAlwaysFalse]


-- 연습문제 8.5.4 · 탐색 실패의 동치
theorem linearSearch_false_iff
    (target : Nat) (xs : List Nat) :
    linearSearch target xs = false ↔ target ∉ xs := by
  have hs := linearSearch_correct target xs
  unfold SearchSpec at hs
  simpa only [Bool.not_eq_true] using (not_congr hs)


-- 연습문제 8.5.5 · 짝수 탐색의 정확성
theorem hasEven_correct (xs : List Nat) :
    hasEven xs = true ↔ ∃ x, x ∈ xs ∧ x % 2 = 0 := by
  induction xs with
  | nil => simp [hasEven]
  | cons x xs ih =>
    by_cases hx : x % 2 = 0
    · simp [hasEven, hx]
    · simp [hasEven, hx, ih]


-- 연습문제 8.5.6 · 모든 원소의 짝수 여부 검사
theorem allEven_correct (xs : List Nat) :
    allEven xs = true ↔ ∀ x, x ∈ xs → x % 2 = 0 := by
  induction xs with
  | nil => simp [allEven]
  | cons x xs ih =>
    by_cases hx : x % 2 = 0
    · simp [allEven, hx, ih]
    · simp [allEven, hx]


-- 연습문제 8.5.7 · 위치를 반환하는 선형 탐색
def IndexSearchSpec (target : Nat) (xs : List Nat)
    (r : Option Nat) : Prop :=
  match r with
  | none => target ∉ xs
  | some i => xs[i]? = some target

theorem findIndex_correct (target : Nat) (xs : List Nat) :
    IndexSearchSpec target xs (findIndex target xs) := by
  induction xs with
  | nil => simp [findIndex, IndexSearchSpec]
  | cons x xs ih =>
    by_cases hx : x = target
    · simp [findIndex, IndexSearchSpec, hx]
    · cases h : findIndex target xs with
      | none =>
        simpa [findIndex, IndexSearchSpec, hx,
          Ne.symm hx, h] using ih
      | some i =>
        simpa [findIndex, IndexSearchSpec, hx, h] using ih


-- 연습문제 8.6.1 · 삽입 정렬의 실행 과정 추적
#eval insertionSort [3, 2, 1, 2]  -- [1, 2, 2, 3]


-- 연습문제 8.6.2 · 오름차순 조건 판별
example : Sorted [] := List.Pairwise.nil
example : Sorted [3] := by simp [Sorted]
example : Sorted [1, 2, 2, 4] := by
  unfold Sorted
  decide
example : ¬ Sorted [1, 3, 2] := by
  unfold Sorted
  decide


-- 연습문제 8.6.3 · 인접한 원소를 교환하여 순열 증명하기
example : ([1, 2, 3] : List Nat).Perm [2, 3, 1] := by
  have first : ([1, 2, 3] : List Nat).Perm [2, 1, 3] :=
    List.Perm.swap 2 1 [3]
  have second : ([2, 1, 3] : List Nat).Perm [2, 3, 1] :=
    List.Perm.cons 2 (List.Perm.swap 3 1 [])
  exact first.trans second


-- 연습문제 8.6.5 · 삽입 후 리스트의 길이
theorem insertNat_length (x : Nat) (xs : List Nat) :
    (insertNat x xs).length = xs.length + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
    by_cases h : x ≤ y
    · rw [insertNat, ite_eq_left h]
      rfl
    · rw [insertNat, ite_eq_right h]
      simp only [List.length_cons, ih]

example (x : Nat) (xs : List Nat) :
    (insertNat x xs).length = xs.length + 1 := by
  simpa only [List.length_cons] using
    (insert_perm x xs).length_eq


-- 연습문제 8.6.6 · 정렬 전후의 길이 보존
theorem insertionSort_length (xs : List Nat) :
    (insertionSort xs).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [insertionSort, insertNat_length, ih,
      List.length_cons]

example (xs : List Nat) :
    (insertionSort xs).length = xs.length :=
  (insertionSort_perm xs).length_eq


-- 연습문제 8.6.7 · 정렬 전후의 원소 포함 관계
example (a : Nat) (xs : List Nat) :
    a ∈ insertionSort xs ↔ a ∈ xs :=
  (insertionSort_perm xs).mem_iff


-- 연습문제 8.6.8 · 삽입 정렬의 멱등성
theorem insertionSort_eq_self
    (xs : List Nat) (h : Sorted xs) :
    insertionSort xs = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases xs with
    | nil => rfl
    | cons y ys =>
      rcases List.pairwise_cons.mp h with ⟨hhead, htail⟩
      have hxy : x ≤ y := hhead y List.mem_cons_self
      rw [insertionSort, ih htail, insertNat,
        ite_eq_left hxy]

theorem insertionSort_idempotent (xs : List Nat) :
    insertionSort (insertionSort xs) = insertionSort xs :=
  insertionSort_eq_self (insertionSort xs)
    (insertionSort_sorted xs)


-- 연습문제 8.6.9 · 내림차순 삽입 정렬 검증
def SortedDescending (xs : List Nat) : Prop :=
  xs.Pairwise (· ≥ ·)

def insertNatDescending (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys =>
    if y ≤ x then x :: y :: ys
    else y :: insertNatDescending x ys

def insertionSortDescending : List Nat → List Nat
  | [] => []
  | x :: xs =>
    insertNatDescending x (insertionSortDescending xs)

theorem insertDescending_perm (x : Nat) (xs : List Nat) :
    (insertNatDescending x xs).Perm (x :: xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    by_cases h : y ≤ x
    · rw [insertNatDescending, ite_eq_left h]
    · rw [insertNatDescending, ite_eq_right h]
      exact (List.Perm.cons y ih).trans
        (List.Perm.swap x y ys)


theorem insertDescending_preserves_upperBound
    (a x : Nat) (xs : List Nat)
    (hx : x ≤ a) (hxs : ∀ y, y ∈ xs → y ≤ a) :
    ∀ y, y ∈ insertNatDescending x xs → y ≤ a := by
  intro y hy
  have hm : y ∈ x :: xs :=
    (insertDescending_perm x xs).mem_iff.mp hy
  rcases List.mem_cons.mp hm with hyx | hmem
  · rw [hyx]
    exact hx
  · exact hxs y hmem

theorem insertDescending_sorted
    (x : Nat) (xs : List Nat) (h : SortedDescending xs) :
    SortedDescending (insertNatDescending x xs) := by
  induction xs with
  | nil => simp [insertNatDescending, SortedDescending]
  | cons y ys ih =>
    rcases List.pairwise_cons.mp h with ⟨hhead, htail⟩
    by_cases hyx : y ≤ x
    · rw [insertNatDescending, ite_eq_left hyx]
      apply List.Pairwise.cons _ h
      intro z hz
      rcases List.mem_cons.mp hz with heq | hmem
      · rw [heq]
        exact hyx
      · exact Nat.le_trans (hhead z hmem) hyx
    · rw [insertNatDescending, ite_eq_right hyx]
      exact List.Pairwise.cons
        (insertDescending_preserves_upperBound y x ys
          (Nat.le_of_lt (Nat.lt_of_not_ge hyx)) hhead)
        (ih htail)


theorem insertionSortDescending_sorted (xs : List Nat) :
    SortedDescending (insertionSortDescending xs) := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    rw [insertionSortDescending]
    exact insertDescending_sorted x
      (insertionSortDescending xs) ih

theorem insertionSortDescending_perm (xs : List Nat) :
    (insertionSortDescending xs).Perm xs := by
  induction xs with
  | nil => exact List.Perm.nil
  | cons x xs ih =>
    rw [insertionSortDescending]
    have hi := insertDescending_perm x
      (insertionSortDescending xs)
    exact hi.trans (List.Perm.cons x ih)

theorem insertionSortDescending_correct (xs : List Nat) :
    SortedDescending (insertionSortDescending xs) ∧
      xs.Perm (insertionSortDescending xs) := by
  constructor
  · exact insertionSortDescending_sorted xs
  · exact (insertionSortDescending_perm xs).symm


namespace BooleanSimplification


-- 연습문제 8.7.1 · 불리언 식을 구문 트리로 표현하기
def practiceExpr : BExpr :=
  .conj (.neg (.var 0)) (.disj (.var 1) (.lit false))

#eval practiceExpr


-- 연습문제 8.7.2 · 변수 할당을 바꾸어 식 계산하기
#eval eval (fun n => n == 1) practiceExpr  -- true
#eval eval sampleEnv practiceExpr          -- false


-- 연습문제 8.7.3 · 드모르간 법칙을 의미적 동등성으로 증명하기
def deMorganLeft : BExpr :=
  .neg (.conj (.var 0) (.var 1))

def deMorganRight : BExpr :=
  .disj (.neg (.var 0)) (.neg (.var 1))

theorem deMorgan_correct :
    SemEquiv deMorganLeft deMorganRight := by
  intro env
  cases h₀ : env 0 <;> cases h₁ : env 1 <;>
    simp [deMorganLeft, deMorganRight, eval, h₀, h₁]


-- 연습문제 8.7.4 · 논리합 단순화의 의미 보존
example (env : Env) (a b : BExpr) :
    eval env (mkDisj a b) = (eval env a || eval env b) := by
  unfold mkDisj
  split <;> simp [eval]


-- 연습문제 8.7.5 · 부정 단순화의 의미 보존
example (env : Env) (e : BExpr) :
    eval env (mkNeg e) = !(eval env e) := by
  cases e <;> simp [mkNeg, eval]


-- 연습문제 8.7.6 · 단순화에서 식의 크기 비증가
theorem mkNeg_size_le (e : BExpr) :
    exprSize (mkNeg e) ≤ 1 + exprSize e := by
  unfold mkNeg
  split <;> simp [exprSize] <;> omega

theorem mkConj_size_le (a b : BExpr) :
    exprSize (mkConj a b) ≤
      1 + exprSize a + exprSize b := by
  unfold mkConj
  split <;> simp [exprSize] <;> omega

theorem mkDisj_size_le (a b : BExpr) :
    exprSize (mkDisj a b) ≤
      1 + exprSize a + exprSize b := by
  unfold mkDisj
  split <;> simp [exprSize] <;> omega


theorem simplify_size_le (e : BExpr) :
    exprSize (simplify e) ≤ exprSize e := by
  induction e with
  | lit b => exact Nat.le_refl _
  | var n => exact Nat.le_refl _
  | neg e ih =>
    have h := mkNeg_size_le (simplify e)
    simp only [simplify, exprSize]
    omega
  | conj a b iha ihb =>
    have h := mkConj_size_le (simplify a) (simplify b)
    simp only [simplify, exprSize]
    omega
  | disj a b iha ihb =>
    have h := mkDisj_size_le (simplify a) (simplify b)
    simp only [simplify, exprSize]
    omega


-- 연습문제 8.7.7 · 단순화 프로그램의 멱등성
def NotLit : BExpr → Prop
  | .lit _ => False
  | _ => True

def CanKeepNeg : BExpr → Prop
  | .lit _ | .neg _ => False
  | _ => True

def Reduced : BExpr → Prop
  | .lit _ | .var _ => True
  | .neg e => Reduced e ∧ CanKeepNeg e
  | .conj a b | .disj a b =>
    Reduced a ∧ Reduced b ∧ NotLit a ∧ NotLit b


theorem reduced_mkNeg (e : BExpr) (h : Reduced e) :
    Reduced (mkNeg e) := by
  cases e
  case neg e =>
    change Reduced e ∧ CanKeepNeg e at h
    change Reduced e
    exact h.1
  all_goals simp_all [mkNeg, Reduced, CanKeepNeg]

theorem reduced_mkConj (a b : BExpr)
    (ha : Reduced a) (hb : Reduced b) :
    Reduced (mkConj a b) := by
  cases a <;> cases b <;> simp_all [mkConj, Reduced, NotLit]
  all_goals split <;> simp_all [Reduced, NotLit]

theorem reduced_mkDisj (a b : BExpr)
    (ha : Reduced a) (hb : Reduced b) :
    Reduced (mkDisj a b) := by
  cases a <;> cases b <;> simp_all [mkDisj, Reduced, NotLit]
  all_goals split <;> simp_all [Reduced, NotLit]

theorem simplify_reduced (e : BExpr) :
    Reduced (simplify e) := by
  induction e with
  | lit b => trivial
  | var n => trivial
  | neg e ih => exact reduced_mkNeg _ ih
  | conj a b iha ihb => exact reduced_mkConj _ _ iha ihb
  | disj a b iha ihb => exact reduced_mkDisj _ _ iha ihb


theorem mkNeg_of_canKeepNeg (e : BExpr) (h : CanKeepNeg e) :
    mkNeg e = .neg e := by
  cases e <;> simp_all [CanKeepNeg, mkNeg]

theorem mkConj_of_notLit (a b : BExpr)
    (ha : NotLit a) (hb : NotLit b) :
    mkConj a b = .conj a b := by
  cases a <;> cases b <;> simp_all [NotLit, mkConj]

theorem mkDisj_of_notLit (a b : BExpr)
    (ha : NotLit a) (hb : NotLit b) :
    mkDisj a b = .disj a b := by
  cases a <;> cases b <;> simp_all [NotLit, mkDisj]

theorem simplify_eq_self_of_reduced
    (e : BExpr) (h : Reduced e) :
    simplify e = e := by
  induction e with
  | lit b => rfl
  | var n => rfl
  | neg e ih =>
    rcases h with ⟨he, hn⟩
    rw [simplify, ih he, mkNeg_of_canKeepNeg e hn]
  | conj a b iha ihb =>
    rcases h with ⟨ha, hb, hna, hnb⟩
    rw [simplify, iha ha, ihb hb,
      mkConj_of_notLit a b hna hnb]
  | disj a b iha ihb =>
    rcases h with ⟨ha, hb, hna, hnb⟩
    rw [simplify, iha ha, ihb hb,
      mkDisj_of_notLit a b hna hnb]

theorem simplify_idempotent (e : BExpr) :
    simplify (simplify e) = simplify e :=
  simplify_eq_self_of_reduced (simplify e)
    (simplify_reduced e)


-- 연습문제 8.7.8 · 산술식 단순화의 구현과 검증
namespace AExpr

def eval (env : Nat → Nat) : AExpr → Nat
  | .lit n => n
  | .var i => env i
  | .add a b => eval env a + eval env b
  | .mul a b => eval env a * eval env b

def mkAdd : AExpr → AExpr → AExpr
  | .lit a, .lit b => .lit (a + b)
  | .lit 0, e => e
  | e, .lit 0 => e
  | a, b => .add a b

def mkMul : AExpr → AExpr → AExpr
  | .lit a, .lit b => .lit (a * b)
  | .lit 0, _ => .lit 0
  | _, .lit 0 => .lit 0
  | .lit 1, e => e
  | e, .lit 1 => e
  | a, b => .mul a b

def simplify : AExpr → AExpr
  | .lit n => .lit n
  | .var i => .var i
  | .add a b => mkAdd (simplify a) (simplify b)
  | .mul a b => mkMul (simplify a) (simplify b)

end AExpr


namespace AExpr

theorem eval_mkAdd (env : Nat → Nat) (a b : AExpr) :
    eval env (mkAdd a b) = eval env a + eval env b := by
  unfold mkAdd
  split <;> simp [eval]

theorem eval_mkMul (env : Nat → Nat) (a b : AExpr) :
    eval env (mkMul a b) = eval env a * eval env b := by
  unfold mkMul
  split <;> simp [eval]

theorem eval_simplify (env : Nat → Nat) (e : AExpr) :
    eval env (simplify e) = eval env e := by
  induction e with
  | lit n => rfl
  | var i => rfl
  | add a b iha ihb =>
    simp [simplify, eval, eval_mkAdd, iha, ihb]
  | mul a b iha ihb =>
    simp [simplify, eval, eval_mkMul, iha, ihb]

#eval simplify (.mul (.add (.lit 2) (.lit 3)) (.lit 1))

end AExpr


end BooleanSimplification
