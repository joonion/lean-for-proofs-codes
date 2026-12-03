/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

private def square (n : Nat) : Nat := n * n
private def rectangleArea (w h : Nat) : Nat := w * h
private def isEven (n : Nat) : Bool := n % 2 == 0


#check (square : Nat → Nat)


#check square 5


#check (isEven : Nat → Bool)
#check isEven 5
#check (rectangleArea : Nat → Nat → Nat)
#check rectangleArea 10 20
