/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def IsPositive (n : Nat) : Prop :=
  0 < n


abbrev PositiveNat :=
  Subtype IsPositive

abbrev PositiveNat' :=
  {n : Nat // n > 0}

#check PositiveNat   -- PositiveNat : Type
#check PositiveNat'  -- PositiveNat' : Type
example (n : PositiveNat) : PositiveNat' := n


abbrev EvenNat :=
  {n : Nat // n % 2 = 0}

abbrev Digit :=
  {n : Nat // n < 10}

abbrev NonEmptyString :=
  {s : String // s.length > 0}

abbrev TripleList :=
  {xs : List Nat // xs.length = 3}


#print Subtype
