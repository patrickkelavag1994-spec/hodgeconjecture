module

public import Lean

public section

/-!
Standalone arithmetic milestone for the Fermat sextic proof program.

This file proves an explicit integer Bezout identity used by the conditional
rank-to-lattice argument. It does not define the Fermat variety, Hodge classes,
algebraic cycles, or a cycle-class map.

No Mathlib dependency is required; compile with:

  lake env lean lean/HodgeConjecture/HodgeAnnihilatorArithmetic.lean
-/
namespace HodgeConjecture.Arithmetic

/-- A recursively defined finite geometric sum. -/
def geometricPrefix (q : Int) : Nat → Int
  | 0 => 0
  | n + 1 => geometricPrefix q n * q + 1

theorem one_sub_mul_geometricPrefix (q : Int) (n : Nat) :
    (1 - q) * geometricPrefix q n = 1 - q ^ n := by
  induction n with
  | zero =>
      simp [geometricPrefix]
  | succ n ih =>
      simp only [geometricPrefix, Int.mul_add, Int.mul_one]
      have hfactor :
          (1 - q) * (geometricPrefix q n * q) =
            ((1 - q) * geometricPrefix q n) * q := by
        ac_rfl
      rw [hfactor, ih, Int.sub_mul, Int.one_mul, Int.pow_succ]
      omega

theorem int_mul_pow (a b : Int) (n : Nat) :
    (a * b) ^ n = a ^ n * b ^ n := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      simp only [Int.pow_succ, ih]
      ac_rfl

def coefficientTwo (a b : Int) : Int :=
  (3 ^ 9 * b ^ 9) * geometricPrefix (2 * a) 10

def coefficientThree (b : Int) : Int :=
  geometricPrefix (3 * b) 9

def coefficientAnnihilator (a b : Int) : Int :=
  a ^ 10 * b ^ 9

/-- Explicit Bezout identity for determinants congruent to 1 modulo 2 and 3. -/
theorem sexticBezout (a b : Int) :
    (1 - 2 * a) * coefficientTwo a b +
      (1 - 3 * b) * coefficientThree b +
      20155392 * coefficientAnnihilator a b = 1 := by
  have h2 := one_sub_mul_geometricPrefix (2 * a) 10
  have h3 := one_sub_mul_geometricPrefix (3 * b) 9
  rw [int_mul_pow] at h2 h3
  have hN : (20155392 : Int) = (2 : Int) ^ 10 * 3 ^ 9 := by
    decide
  change
    (1 - 2 * a) * ((3 ^ 9 * b ^ 9) * geometricPrefix (2 * a) 10) +
      (1 - 3 * b) * geometricPrefix (3 * b) 9 +
      20155392 * (a ^ 10 * b ^ 9) = 1
  have hfactor :
      (1 - 2 * a) * ((3 ^ 9 * b ^ 9) * geometricPrefix (2 * a) 10) =
        (3 ^ 9 * b ^ 9) *
          ((1 - 2 * a) * geometricPrefix (2 * a) 10) := by
    ac_rfl
  rw [hfactor, h2, h3, hN, Int.mul_sub, Int.mul_one]
  have hcross :
      (3 ^ 9 * b ^ 9) * ((2 : Int) ^ 10 * a ^ 10) =
        ((2 : Int) ^ 10 * 3 ^ 9) * (a ^ 10 * b ^ 9) := by
    ac_rfl
  rw [hcross]
  omega

/-- The determinant modulo 3 can be either 1 or 2. -/
theorem determinantBezout (d2 d3 a b : Int)
    (h2 : d2 = 1 - 2 * a)
    (h3 : d3 = 1 - 3 * b ∨ d3 = 2 - 3 * b) :
    ∃ u v w : Int, d2 * u + d3 * v + 20155392 * w = 1 := by
  rcases h3 with h3 | h3
  · exact ⟨coefficientTwo a b, coefficientThree b,
      coefficientAnnihilator a b, by rw [h2, h3]; exact sexticBezout a b⟩
  · let b' : Int := 2 * b - 1
    have hb' : 2 * d3 = 1 - 3 * b' := by
      dsimp [b']
      rw [h3]
      omega
    refine ⟨coefficientTwo a b', 2 * coefficientThree b',
      coefficientAnnihilator a b', ?_⟩
    have hscale :
        d3 * (2 * coefficientThree b') =
          (2 * d3) * coefficientThree b' := by
      ac_rfl
    rw [hscale, h2, hb']
    exact sexticBezout a b'

#print axioms one_sub_mul_geometricPrefix
#print axioms int_mul_pow
#print axioms sexticBezout
#print axioms determinantBezout

end HodgeConjecture.Arithmetic
