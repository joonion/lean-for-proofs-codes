/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace Chapter04Polymorphism


def identity (α : Type) (x : α) : α :=
  x


#check identity
#check identity Nat
#check identity Bool
#check identity String

#eval identity Nat 10
#eval identity Bool true
#eval identity String "Lean"


end Chapter04Polymorphism
