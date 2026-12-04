/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter08.Section07.Subsection04


namespace BooleanSimplification


theorem eval_mkConj (env : Env) (a b : BExpr) :
    eval env (mkConj a b) =
      (eval env a && eval env b) := by
  unfold mkConj
  split
  all_goals simp [eval]


section
variable
  (eval_mkDisj : ∀ (env : Env) (a b : BExpr),
    eval env (mkDisj a b) = (eval env a || eval env b))
  (eval_mkNeg : ∀ (env : Env) (e : BExpr),
    eval env (mkNeg e) = !(eval env e))
include eval_mkDisj eval_mkNeg

theorem eval_simplify (env : Env) (e : BExpr) :
    eval env (simplify e) = eval env e := by
  induction e with
  | lit b => rfl
  | var n => rfl
  | neg e ih =>
    simp [simplify, eval, eval_mkNeg, ih]
  | conj a b iha ihb =>
    calc
      eval env (simplify (.conj a b)) =
          eval env (mkConj (simplify a) (simplify b)) := rfl
      _ = (eval env (simplify a) &&
           eval env (simplify b)) :=
            eval_mkConj env (simplify a) (simplify b)
      _ = (eval env a && eval env b) := by rw [iha, ihb]
      _ = eval env (.conj a b) := rfl
  | disj a b iha ihb =>
    simp [simplify, eval, eval_mkDisj, iha, ihb]

theorem simplify_correct (e : BExpr) :
    SemEquiv (simplify e) e := by
  intro env
  exact eval_simplify eval_mkDisj eval_mkNeg env e
end

#print axioms simplify_correct


def simplifyIdentity (e : BExpr) : BExpr := e

def expandExpr (e : BExpr) : BExpr := .conj e (.lit true)

def exprSize : BExpr → Nat
  | .lit _ => 1
  | .var _ => 1
  | .neg e => 1 + exprSize e
  | .conj a b => 1 + exprSize a + exprSize b
  | .disj a b => 1 + exprSize a + exprSize b

example (e : BExpr) : SemEquiv (simplifyIdentity e) e := by
  intro env
  rfl

example (e : BExpr) : SemEquiv (expandExpr e) e := by
  intro env
  simp [expandExpr, eval]

#eval (exprSize (simplifyIdentity sampleExpr),
  exprSize (expandExpr sampleExpr),
  exprSize (simplify sampleExpr))


namespace Practice


-- 연습문제 8.7.4 · 논리합 단순화의 의미 보존
theorem eval_mkDisj (env : Env) (a b : BExpr) :
    eval env (mkDisj a b) = (eval env a || eval env b) := by
  sorry

#print axioms Practice.eval_mkDisj


-- 연습문제 8.7.5 · 부정 단순화의 의미 보존
theorem eval_mkNeg (env : Env) (e : BExpr) :
    eval env (mkNeg e) = !(eval env e) := by
  sorry

#print axioms Practice.eval_mkNeg


theorem simplify_correct (e : BExpr) :
    SemEquiv (simplify e) e :=
  BooleanSimplification.simplify_correct
    eval_mkDisj eval_mkNeg e

#print axioms Practice.simplify_correct


end Practice


-- 연습문제 8.7.6 · 단순화에서 식의 크기 비증가
#check
  (∀ e : BExpr, exprSize (simplify e) ≤ exprSize e)


-- 연습문제 8.7.8 · 산술식 단순화의 구현과 검증
inductive AExpr where
  | lit : Nat → AExpr
  | var : Nat → AExpr
  | add : AExpr → AExpr → AExpr
  | mul : AExpr → AExpr → AExpr
  deriving Repr


end BooleanSimplification
