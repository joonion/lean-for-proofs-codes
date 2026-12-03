/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#check [10, 20, 30]
#check [10, 20, 30, 40, 50]
#check #[10, 20, 30]
#check #[10, 20, 30, 40, 50]
#check #v[10, 20, 30]
#check #v[10, 20, 30, 40, 50]


#print Vector
#check @Vector.mk


def samples : Vector Nat 3 :=
  ⟨#[10, 20, 30], rfl⟩

#eval samples.toArray
#check samples.size_toArray


def fourSamples : Vector Nat 4 :=
  ⟨#[10, 20, 30, 40], rfl⟩

#check fourSamples


#check samples.push 40
#check samples.pop
#check samples.map (fun n => n * 2)
