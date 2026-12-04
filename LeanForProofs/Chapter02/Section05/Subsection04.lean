/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

#eval
  match (5 : Nat) with
  | 0 => 0
  | k => k * k

#eval
  match "Lean" with
  | "Lean" => 1
  | _ => 0


#eval
  match (5 : Nat) with
  | 0 => 0
  | k + 1 => k
