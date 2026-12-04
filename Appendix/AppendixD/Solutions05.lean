/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter05.Section01.Subsection02
import LeanForProofs.Chapter05.Section02.Subsection04
import LeanForProofs.Chapter05.Section06.Subsection05


-- 연습문제 5.1.1 · 식의 타입 구분하기
#check 3 + 4       -- 3 + 4 : Nat
#check 7           -- 7 : Nat
#check 3 + 4 = 7   -- 3 + 4 = 7 : Prop
#check 3 + 4 = 8   -- 3 + 4 = 8 : Prop
#check 3 + 4 == 8  -- 3 + 4 == 8 : Bool
#eval 3 + 4 == 8   -- false


-- 연습문제 5.1.2 · 정의적 등식 확인하기
#reduce fiveNat + 1                           -- 6
#reduce (fun x : Nat => x * 2) (fiveNat - 2)  -- 6
#reduce (fiveNat, 8).2                        -- 8


#check (smallIndex : Fin (1 + 4))


-- 연습문제 5.1.3 · Eq와 =의 관계 이해하기
#check Eq true false  -- true = false : Prop
#check true = true    -- true = true : Prop
#check Eq true true   -- true = true : Prop
#check true = false   -- true = false : Prop


-- 연습문제 5.1.4 · 증명 항의 타입 확인하기
#check Eq.refl 8  -- Eq.refl 8 : 8 = 8

theorem twiceFour : 4 + 4 = 8 := Eq.refl 8

#check twiceFour  -- twiceFour : 4 + 4 = 8


-- 연습문제 5.1.5 · rfl로 증명할 수 있는 등식 판별하기
example : 3 * 4 = 12 := rfl
example (n : Nat) : n + 0 = n := rfl
example (n : Nat) : (fun x => x) n = n := rfl


-- 연습문제 5.2.1 · 반사성에 의한 증명 작성하기
example : 4 * 3 = 12 := rfl
example (n : Nat) : (fun x : Nat => x + 0) n = n := rfl
example (n : Nat) : n + 2 = Nat.succ (Nat.succ n) := rfl


-- 연습문제 5.2.2 · 항 방식과 택틱 방식의 증명 비교하기
theorem mulThreeFour : 3 * 4 = 12 :=
  Eq.refl 12

example : 3 * 4 = 12 := by
  exact Eq.refl 12

example : 3 * 4 = 12 := by
  rfl


-- 연습문제 5.2.3 · 증명 문맥과 목표 읽기
example (x y : Nat) (hxy : x = y) : x + 0 = y := by
  exact hxy


-- 연습문제 5.2.4 · 함수 정의 전개하기
example (n : Nat) :
    squareNat (n + 1) = (n + 1) * (n + 1) := by
  rfl

example (n : Nat) :
    squareNat (n + 1) = (n + 1) * (n + 1) := by
  unfold squareNat
  rfl


-- 연습문제 5.2.5 · 증명 목표 변환하기
example (n : Nat) :
    squareNat (n + 1) = (n + 1) * (n + 1) := by
  change (n + 1) * (n + 1) = (n + 1) * (n + 1)
  rfl


-- 연습문제 5.2.6 · 계산에 의한 증명의 한계 설명하기
example (n : Nat) : n + 0 = n := by
  rfl

example (n : Nat) : 0 + n = n := by
  exact Nat.zero_add n

example : 4 + 0 = 0 + 4 := by
  rfl


-- 연습문제 5.3.1 · 등식의 기본 성질에 관한 타입 해석하기
#check @Eq.refl  -- ∀ {α : Sort u_1} (a : α), a = a
#check @Eq.symm
#check @Eq.trans

example (a : Bool) : a = a :=
  Eq.refl a


-- 연습문제 5.3.2 · 등식의 방향 바꾸기
example (p q : Bool) (h : p = q) : q = p :=
  Eq.symm h

example (p q : Bool) (h : p = q) : q = p :=
  h.symm


-- 연습문제 5.3.3 · 여러 등식 연결하기
example (a b c d : Nat)
    (h₁ : a = b) (h₂ : b = c) (h₃ : c = d) : a = d :=
  Eq.trans (Eq.trans h₁ h₂) h₃


-- 연습문제 5.3.4 · 잘못 연결된 등식의 증명 수정하기
example (a b c : Nat) (h₁ : b = a) (h₂ : b = c) :
    a = c :=
  Eq.trans (Eq.symm h₁) h₂


-- 연습문제 5.3.5 · 함수 적용에 관한 등식 증명하기
example (p q : Nat) (h : p = q) :
    p * p + 2 = q * q + 2 :=
  congrArg (fun x => x * x + 2) h


-- 연습문제 5.3.6 · 등식의 기본 성질을 결합하여 증명하기
example (a b c : Nat) (h₁ : b = a) (h₂ : b = c) :
    a * a + 1 = c * c + 1 := by
  exact congrArg (fun x => x * x + 1)
    (Eq.trans (Eq.symm h₁) h₂)


-- 연습문제 5.4.1 · 등식과 대입의 원리 이해하기
example (p q k : Nat) (h : p = q) (hp : p * 2 = k) :
    q * 2 = k :=
  Eq.subst (motive := fun x => x * 2 = k) h hp


-- 연습문제 5.4.2 · 목표 재작성하기
example (p q : Nat) (h : p = q) :
    p * p + 2 = q * q + 2 := by
  rw [h]


-- 연습문제 5.4.3 · 재작성 방향 선택하기
example (a b c : Nat) (h : a = b) (k : a + 2 = c) :
    b + 2 = c := by
  rw [← h]
  exact k


-- 연습문제 5.4.4 · 재작성 순서 결정하기
example (w x y z : Nat) (f g : Nat → Nat)
    (h₁ : x = y) (h₂ : f y = z) (h₃ : g z = w) :
    g (f x) = w := by
  rw [h₁, h₂, h₃]


-- 연습문제 5.4.5 · 가정 재작성하기
example (a b c : Nat) (h : a = b) (k : b * 2 = c) :
    a * 2 = c := by
  rw [← h] at k
  exact k


-- 연습문제 5.4.6 · 재작성할 식 지정하기
example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  rw [Nat.mul_comm b c]


-- 연습문제 5.4.7 · 자연수의 연산 법칙 활용하기
example (a b c : Nat) : (a + b) * c = c * a + c * b := by
  rw [Nat.add_mul]
  rw [Nat.mul_comm a c]
  rw [Nat.mul_comm b c]


example (a b c : Nat) : (a + b) * c = c * a + c * b := by
  rw [Nat.mul_comm (a + b) c]
  rw [Nat.mul_add]


-- 연습문제 5.5.1 · 등식의 연쇄 구성하기
example (p q r s : Nat)
    (h₁ : p = q + 1) (h₂ : q + 1 = r) (h₃ : r = s) :
    p = s :=
  Eq.trans (Eq.trans h₁ h₂) h₃


-- 연습문제 5.5.2 · calc를 이용하여 증명하기
example (a b : Nat) (h : a = b) : a + 1 = 1 + b := by
  calc
    a + 1 = b + 1 := by rw [h]
    _ = 1 + b := Nat.add_comm b 1


-- 연습문제 5.5.3 · 재작성 증명을 단계적 증명으로 변환하기
example (a b c : Nat) : a * (b + c) = a * c + a * b := by
  calc
    a * (b + c) = a * (c + b) := by rw [Nat.add_comm b c]
    _ = a * c + a * b := by rw [Nat.mul_add]


-- 연습문제 5.5.4 · 중간 결과를 증명하고 활용하기
example (a b c : Nat) (h₁ : b = a) (h₂ : b = c) :
    a * 2 = c * 2 := by
  have hac : a = c := by
    rw [← h₁]
    exact h₂
  exact congrArg (fun x => x * 2) hac


-- 연습문제 5.5.5 · 보조 정리 정의하기
theorem mulSwapRight (a b c : Nat) :
    a * b * c = a * c * b := by
  calc
    a * b * c = a * (b * c) := Nat.mul_assoc a b c
    _ = a * (c * b) := by rw [Nat.mul_comm b c]
    _ = a * c * b := (Nat.mul_assoc a c b).symm

#check mulSwapRight

example (a b c d : Nat) :
    a * b * c * d = a * c * b * d := by
  rw [mulSwapRight a b c]


-- 연습문제 5.5.6 · 단계적 증명 설계하기
example (a b c d : Nat) :
    (a + b) * (c + d) = a * c + a * d + b * c + b * d := by
  calc
    (a + b) * (c + d) = a * (c + d) + b * (c + d) := by
      rw [Nat.add_mul]
    _ = (a * c + a * d) + (b * c + b * d) := by
      rw [Nat.mul_add a c d, Nat.mul_add b c d]
    _ = a * c + a * d + b * c + b * d := by
      rw [← Nat.add_assoc (a * c + a * d) (b * c) (b * d)]


example (a b c d : Nat) :
    (a + b) * (c + d) = a * c + a * d + b * c + b * d := by
  have ha : a * (c + d) = a * c + a * d := Nat.mul_add a c d
  have hb : b * (c + d) = b * c + b * d := Nat.mul_add b c d
  rw [Nat.add_mul, ha, hb]
  rw [Nat.add_assoc (a * c + a * d) (b * c) (b * d)]


-- 연습문제 5.6.1 · 불리언 연산의 성질 증명하기
example (b : Bool) : (b && true) = b := by
  cases b with
  | false => rfl
  | true => rfl


-- 연습문제 5.6.3 · 자연수에 관한 기본 성질 증명하기
example (n : Nat) : n + 1 = 1 + n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change Nat.succ (k + 1) = Nat.succ (1 + k)
    exact congrArg Nat.succ ih


-- 연습문제 5.6.4 · 귀납 대상 선택하기
example (a b : Nat) : a + (0 + b) = a + b := by
  induction b with
  | zero => rfl
  | succ k ih =>
    change Nat.succ (a + (0 + k)) = Nat.succ (a + k)
    exact congrArg Nat.succ ih


-- 연습문제 5.6.5 · 자연수 곱셈의 기본 성질 증명하기
example (n : Nat) : 1 * n = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      1 * Nat.succ k = 1 * k + 1 := rfl
      _ = k + 1 := by rw [ih]
      _ = Nat.succ k := rfl


-- 연습문제 5.6.6 · 보조 정리를 이용한 귀납적 증명
example (a b c : Nat) : a + (b + c) = b + (a + c) := by
  induction c with
  | zero => exact myAddComm a b
  | succ k ih =>
    change Nat.succ (a + (b + k)) = Nat.succ (b + (a + k))
    exact congrArg Nat.succ ih


-- 연습문제 5.6.7 · 리스트의 성질 증명하기
example {α : Type} (xs ys : List α) :
    (xs ++ []) ++ ys = xs ++ ys := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change x :: ((xs ++ []) ++ ys) = x :: (xs ++ ys)
    exact congrArg (List.cons x) ih


-- 연습문제 5.6.8 · 재귀자를 이용한 증명
example {α : Type} (xs ys : List α) :
    (xs ++ []) ++ ys = xs ++ ys :=
  List.rec (motive := fun zs => (zs ++ []) ++ ys = zs ++ ys)
    rfl (fun x _ ih => congrArg (List.cons x) ih) xs


-- 연습문제 5.7.1 · 재작성 증명을 단순화 증명으로 변환하기
example (a b : Nat) : a * 1 + b * 0 = a := by
  simp


-- 연습문제 5.7.2 · 가정과 목표를 단순화하기
example (a b : Nat) (h : a * 1 + 0 = 0 + b) :
    a * 1 = b + 0 := by
  simp at h
  simp
  exact h


-- 연습문제 5.7.3 · 단순화 규칙 지정하기
example (a b : Nat) : a * (b + 0) + 0 = a * b := by
  simp only [Nat.add_zero]


-- 연습문제 5.7.4 · 기존 증명 항을 이용하여 목표 해결하기
example (a b : Nat) (h : 1 * a = b) : a = 0 + b := by
  simpa only [Nat.one_mul, Nat.zero_add] using h


-- 연습문제 5.7.5 · 결정 절차를 이용하여 증명하기
#eval decide (31 % 6 = 1)  -- true
#eval decide (31 % 6 = 2)  -- false

example : 31 % 6 = 1 := by
  decide

example : 31 % 6 ≠ 2 := by
  decide


-- 연습문제 5.7.6 · 귀납적 증명을 단순화하기
example (n : Nat) : 0 * n = 0 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [Nat.mul_succ, ih, Nat.add_zero]
