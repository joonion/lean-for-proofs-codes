/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

namespace Chapter04Polymorphism


def identity (α : Type) (x : α) : α :=
  x


#check identity
#check identity Nat     -- identity Nat : Nat → Nat
#check identity Bool    -- identity Bool : Bool → Bool
#check identity String  -- identity String : String → String

#eval identity Nat 10         -- 10
#eval identity Bool true      -- true
#eval identity String "Lean"  -- "Lean"


end Chapter04Polymorphism
