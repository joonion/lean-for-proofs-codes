/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def badFactorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * badFactorial n

#eval badFactorial 4
