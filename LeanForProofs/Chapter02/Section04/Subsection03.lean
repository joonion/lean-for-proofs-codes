/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def width : Nat := 10
def height : Nat := 20


def area : Nat := width * height
def perimeter : Nat := 2 * (width + height)

#eval area       -- 200
#eval perimeter  -- 60
