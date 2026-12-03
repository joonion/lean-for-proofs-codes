/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section04.Subsection03
import LeanForProofs.Chapter04.Section07.Subsection05


namespace Chapter04Solutions


-- 연습문제 4.1.1 · 항의 타입 확인하기
#check 42
#check 2 * 3 + 1
#check false
#check [true, false]
#check Nat.succ
#check (fun x : Nat => x * x)
#check Nat
#check Bool → Nat


-- 연습문제 4.1.2 · 문맥에서 타입 판단하기
section
variable (n : Nat)
variable (f : Nat → String)
variable (g : String → Bool)

#check f n
#check g (f n)
#check fun x : Nat => g (f x)
end


-- 연습문제 4.1.3 · 타입 오류 분석하기
def a : Nat := 3
def b : Bool := true
def c : Nat → Nat := fun n : Nat => n + 1

#check a
#check b
#check c
#eval a
#eval b
#eval c 3


-- 연습문제 4.2.1 · 유니버스 수준 확인하기
#check Nat
#check Nat → Bool
#check Type
#check Type 2
#check List Nat
#check List Type
#check List (Type 2)


-- 연습문제 4.2.2 · Sort, Type, Prop의 관계 읽기
#check Sort 0
#check Sort 1
#check Sort 2
#check Prop
#check True
#check False
#check Bool
#check true
#check (3 = 5)
#check (3 == 5)


def A : Sort 0 := True
def B : Sort 1 := Nat
def C : Type := Prop
def D : Type := Nat
def E : Type 1 := Type

#check A
#check B
#check C
#check D
#check E


-- 연습문제 4.3.1 · 같은 값을 두 번 담는 다형적 함수 만들기
def duplicate (α : Type) (x : α) : α × α :=
  (x, x)

#eval duplicate Nat 3
#eval duplicate Bool true
#eval duplicate String "Lean"


-- 연습문제 4.3.2 · 암시적 타입 인수를 추론하고 지정하기
def duplicateImplicit {α : Type} (x : α) : α × α :=
  (x, x)

#eval duplicateImplicit 3
#eval duplicateImplicit true
#eval @duplicateImplicit Int 3
#eval duplicateImplicit (α := String) "Lean"

#check duplicateImplicit 3
#check @duplicateImplicit Int 3


-- 연습문제 4.3.3 · 타입 생성자와 유니버스 수준 확인하기
#check List Nat
#check List Type
#check Option Bool
#check Option Type
#check Prod Nat Bool
#check Prod Nat Type
#check Prod Type (Type 1)


section
universe u

def duplicateU {α : Type u} (x : α) : α × α :=
  (x, x)
end

#check duplicateU 3
#check duplicateU Nat
#check duplicateU Type


-- 연습문제 4.4.1 · 값에 의존하는 타입 읽기
#check Fin 0
#check Fin 10
#check Vector Nat 4
#check Vector Bool 4
#check Vector Nat 5


-- 연습문제 4.4.2 · 자연수를 타입에 대응시키기
def NumberType (n : Nat) : Type :=
  match n with
  | 0 => Bool
  | 1 => Nat
  | _ + 2 => String

#reduce (types := true) NumberType 0
#reduce (types := true) NumberType 1
#reduce (types := true) NumberType 2
#reduce (types := true) NumberType 10


-- 연습문제 4.4.3 · 의존 함수 적용의 타입 판단하기
section
variable (f : (n : Nat) → Fin (n + 2))
variable (g : (n : Nat) → Vector Bool n)
#check f 0
#check f 3
#check g 2
#check g 5

#reduce (types := true) Fin (0 + 2)
#reduce (types := true) Fin (3 + 2)
end


-- 연습문제 4.4.4 · 타입족에 따라 기본값 정하기
def numberDefault (n : Nat) : NumberType n :=
  match n with
  | 0 => false
  | 1 => (100 : Nat)
  | _ + 2 => "Lean"

#eval (numberDefault 0 : Bool)
#eval (numberDefault 1 : Nat)
#eval (numberDefault 2 : String)


-- 연습문제 4.5.1 · 명제와 불리언 값 구분하기
#check true
#check True
#check false
#check False
#check (3 + 4 = 7)
#check (3 + 4 == 7)
#check (decide (3 < 5))
#check (fun n : Nat => n % 2 = 0)


def IsPositive (n : Nat) : Prop :=
  0 < n

#check IsPositive 0
#check IsPositive 3


-- 연습문제 4.5.2 · 명제와 증명 항의 타입 판단하기
def p₁ : Prop := True
def p₂ : Prop := true
def p₃ : Prop := 2 + 3 = 6

#print p₂


theorem h₁ : True := True.intro
theorem h₃ : 2 + 3 = 5 := rfl

#check h₁
#check h₃


-- 연습문제 4.5.3 · 함수를 이용하여 증명 항 구성하기
theorem identityProp (P : Prop) : P → P :=
  fun h => h

theorem implicationApply (P Q : Prop)
    (h : P → Q) (hp : P) : Q :=
  h hp

example : True → True :=
  identityProp True


-- 연습문제 4.6.1 · 서브타입 정의하기
abbrev OddNat :=
  {n : Nat // n % 2 = 1}

abbrev Percentage :=
  {n : Nat // n ≤ 100}

abbrev PairList :=
  {xs : List Nat // xs.length = 2}

#check OddNat
#check Percentage
#check PairList

example : Percentage :=
  ⟨100, Nat.le_refl 100⟩


-- 연습문제 4.6.2 · 서브타입의 항 생성하기
def three : OddNat := ⟨3, rfl⟩
def nine : OddNat := ⟨9, rfl⟩
def pairList : PairList := ⟨[10, 20], rfl⟩

#eval three.val
#eval nine.val
#eval pairList.val


def fiveOdd : OddNat := ⟨5, rfl⟩

#check fiveOdd


-- 연습문제 4.6.3 · 서브타입을 이용하여 함수 정의하기
namespace Chapter04SubtypeExercises

abbrev PositiveNat :=
  {n : Nat // n > 0}


def positiveOffset (n : Nat) : PositiveNat :=
  ⟨n + 3, Nat.zero_lt_succ (n + 2)⟩

#eval (positiveOffset 0).val
#eval (positiveOffset 5).val

theorem positiveOffsetProof (n : Nat) :
    (positiveOffset n).val > 0 :=
  (positiveOffset n).property


end Chapter04SubtypeExercises


-- 연습문제 4.6.4 · 의존 쌍 활용하기
def choice₁ : Σ b : Bool, ChoiceType b :=
  ⟨true, (100 : Nat)⟩

def choice₂ : Σ b : Bool, ChoiceType b :=
  ⟨false, "Lean"⟩

#check choice₁.snd
#check choice₂.snd
#eval (choice₁.snd : Nat)
#eval (choice₂.snd : String)


-- 연습문제 4.7.1 · 유한 자연수 타입 활용하기
def onlyIndex : Fin 1 := ⟨0, Nat.lt_succ_self 0⟩
def lastOfFive : Fin 5 := ⟨4, Nat.lt_succ_self 4⟩
def lastOfTen : Fin 10 := ⟨9, Nat.lt_succ_self 9⟩

#check onlyIndex
#check lastOfFive
#check lastOfTen


#eval (10 : Fin 3)
#eval (10 : Fin 4)
#eval (10 : Fin 5)


-- 연습문제 4.7.2 · 벡터 연산의 타입 판단하기
def smallVector : Vector Nat 3 := #v[1, 2, 3]

#check smallVector.push 4
#check smallVector.pop
#check smallVector.map (fun x => x + 1)
#check (smallVector.push 4).push 5


-- 연습문제 4.7.3 · 인덱스를 갖는 귀납적 타입족 활용하기
def flags : IndexedList Bool 3 :=
  .cons true (.cons false (.cons true .nil))

def indexedNumbers : IndexedList Nat 4 :=
  .cons 10 (.cons 20 (.cons 30 (.cons 40 .nil)))

#check flags
#check indexedNumbers


def IndexedList.tail {α : Type u} {n : Nat}
    (xs : IndexedList α (n + 1)) : IndexedList α n :=
  match xs with
  | .cons _ rest => rest

#eval (Chapter04Solutions.IndexedList.tail
  indexedNumbers).length
#eval (Chapter04Solutions.IndexedList.tail
  indexedNumbers).head


-- 연습문제 4.7.4 · 안전한 벡터 연산 정의하기
def firstElement {α : Type u} {n : Nat}
    (xs : Vector α (n + 1)) : α :=
  xs.get 0

def lastElement {α : Type u} {n : Nat}
    (xs : Vector α (n + 1)) : α :=
  xs.get (Fin.last n)

#eval firstElement scores
#eval lastElement scores
#eval firstElement (#v[99] : Vector Nat 1)
#eval lastElement (#v[99] : Vector Nat 1)


end Chapter04Solutions
