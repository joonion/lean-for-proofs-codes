/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def badTriangular : Nat → Nat
  | 0 => 0
  | n + 1 => badTriangular n + (n + 1)

#eval badTriangular 4  -- 10
