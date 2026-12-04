/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check [10, 20, 30]           -- [10, 20, 30] : List Nat
#check [10, 20, 30, 40, 50]   -- List Nat
#check #[10, 20, 30]          -- #[10, 20, 30] : Array Nat
#check #[10, 20, 30, 40, 50]  -- Array Nat
#check #v[10, 20, 30]
#check #v[10, 20, 30, 40, 50]  -- Vector Nat 5


#print Vector
#check @Vector.mk


def samples : Vector Nat 3 :=
  ⟨#[10, 20, 30], rfl⟩

#eval samples.toArray        -- #[10, 20, 30]
#check samples.size_toArray  -- samples.toArray.size = 3


def fourSamples : Vector Nat 4 :=
  ⟨#[10, 20, 30, 40], rfl⟩

#check fourSamples  -- fourSamples : Vector Nat 4


#check samples.push 40  -- Vector Nat (3 + 1)
#check samples.pop      -- samples.pop : Vector Nat (3 - 1)
#check samples.map (fun n => n * 2)
