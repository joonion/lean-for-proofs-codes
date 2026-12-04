/-
Copyright (c) 2026 Joonion Bae
Released under Apache 2.0 license as described in the file LICENSE.
SPDX-License-Identifier: Apache-2.0
-/

def flag : Bool := true

#eval
  match flag with
  | true => "enabled"
  | false => "disabled"


#check
  (match true with
   | true => 1
   | false => 0)


def direction : Char := 'N'

def directionName : String :=
  match direction with
  | 'N' => "North"
  | 'S' => "South"
  | 'E' => "East"
  | 'W' => "West"
  | _ => "Unknown"

#eval directionName  -- "North"
