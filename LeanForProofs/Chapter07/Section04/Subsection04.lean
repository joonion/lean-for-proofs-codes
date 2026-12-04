/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

inductive Formula where
  | lit : Bool → Formula
  | var : Nat → Formula
  | neg : Formula → Formula
  | conj : Formula → Formula → Formula
  deriving Repr


namespace Formula

def renameVars (f : Nat → Nat) : Formula → Formula
  | .lit b => .lit b
  | .var n => .var (f n)
  | .neg p => .neg (renameVars f p)
  | .conj p q => .conj (renameVars f p) (renameVars f q)

def size : Formula → Nat
  | .lit _ => 1
  | .var _ => 1
  | .neg p => size p + 1
  | .conj p q => size p + size q + 1

end Formula

#eval (Formula.conj (.neg (.var 0)) (.var 1)).renameVars
  (fun n => n + 10)


theorem renameVarsSize (f : Nat → Nat) (p : Formula) :
    (p.renameVars f).size = p.size := by
  induction p with
  | lit b => rfl
  | var n => rfl
  | neg p ih =>
    simp only [Formula.renameVars, Formula.size, ih]
  | conj p q ihP ihQ =>
    simp only [Formula.renameVars, Formula.size, ihP, ihQ]


-- 연습문제 7.4.5 · 논리식의 부정 제거
namespace Formula

def eraseNeg : Formula → Formula
  | .lit b => .lit b
  | .var n => .var n
  | .neg p => eraseNeg p
  | .conj p q => .conj (eraseNeg p) (eraseNeg q)

def negCount : Formula → Nat
  | .lit _ => 0
  | .var _ => 0
  | .neg p => negCount p + 1
  | .conj p q => negCount p + negCount q

end Formula


theorem eraseNegCount (p : Formula) :
    p.eraseNeg.negCount = 0 := by
  sorry
