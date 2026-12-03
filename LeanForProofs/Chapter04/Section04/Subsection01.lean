/-
Copyright (c) 2026 주니온
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

import LeanForProofs.Chapter04.Section03.Subsection01


open Chapter04Polymorphism (identity)

private def double (n : Nat) : Nat := n + n


#check double
#check double 3
#check double 5

#check identity
#check identity Nat
#check identity Bool
