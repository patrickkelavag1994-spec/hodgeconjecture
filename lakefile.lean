import Lake
open Lake DSL

package hodgeconjecture

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.35.0"

@[default_target]
lean_lib HodgeConjecture where
  srcDir := "lean"
