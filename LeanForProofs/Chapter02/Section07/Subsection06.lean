/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def smallestDivisor (n : Nat) : Nat := Id.run do
  let mut result := n
  for i in 2...=n do
    if n % i == 0 then
      result := i
      break
  return result

#eval smallestDivisor 15  -- 3
#eval smallestDivisor 17  -- 17


def sumOdd (n : Nat) : Nat := Id.run do
  let mut total := 0
  for i in 1...=n do
    if i % 2 == 0 then
      continue
    total := total + i
  return total

#eval sumOdd 10  -- 25
