/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section04.Subsection03


def ordinaryPair : Nat × Bool :=
  (3, true)

#check ordinaryPair.1
#check ordinaryPair.2


#check Σ n : Nat, Fin (n + 1)
#check (n : Nat) × Fin (n + 1)


def indexPair : Σ n : Nat, Fin (n + 1) :=
  ⟨3, 2⟩

def indexPair₂ : Σ n : Nat, Fin (n + 1) :=
  ⟨5, 4⟩

#eval indexPair.fst
#eval indexPair.snd.val
#check indexPair.snd
#check (indexPair.snd : Fin 4)
#check (indexPair₂.snd : Fin 6)


def packedNat : Σ α : Type, α :=
  ⟨Nat, 42⟩

def packedBool : Σ α : Type, α :=
  ⟨Bool, true⟩

def packedString : Σ α : Type, α :=
  ⟨String, "Lean"⟩

#check packedNat.snd

def pack (α : Type) (x : α) : Σ β : Type, β :=
  ⟨α, x⟩

#check pack Nat 42
#check pack Bool true
#check pack String "Lean"


#print Sigma


abbrev BoundedNat (n : Nat) :=
  {k : Nat // k < n}

abbrev SizedList (α : Type) (n : Nat) :=
  {xs : List α // xs.length = n}

#print Fin

def indexWithinFour : Fin 4 :=
  ⟨3, Nat.lt_succ_self 3⟩


-- 연습문제 4.6.4 · 의존 쌍 활용하기
def choice₁ : Σ b : Bool, ChoiceType b :=
  sorry

def choice₂ : Σ b : Bool, ChoiceType b :=
  sorry
