import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Topology.Algebra.InfiniteSum.Ring

open scoped BigOperators

def hymanRightHalfPlane : Set ℂ := {k | (0 : ℝ) < k.re}

private noncomputable def hymanPrimePower (p : Nat.Primes) (k : ℂ) : ℂ :=
  (p.val : ℂ) ^ (-k)

private noncomputable def hymanLocalLog (p : Nat.Primes) (a : ℕ) (k : ℂ) : ℂ :=
  Complex.log (1 - hymanPrimePower p k ^ (a + 1)) -
    Complex.log (1 - hymanPrimePower p k)

private noncomputable def hymanRealGeometricSum (p : Nat.Primes) (a : ℕ) (k : ℝ) : ℝ :=
  ∑ j ∈ Finset.range (a + 1), (p.val : ℝ) ^ (-((j : ℝ) * k))

private noncomputable def hymanReciprocalPrime (p : Nat.Primes) : ℝ := (p.val : ℝ)⁻¹

private noncomputable def hymanPhase (τ : ℝ) (p : Nat.Primes) (a : ℕ) (k : ℂ) : ℂ :=
  Complex.exp ((τ : ℂ) * Complex.I * hymanLocalLog p a k)

/-- Subtract the phase at 0 and sum the resulting correction starting at exponent 1. -/
private noncomputable def hymanLocalFactor (τ : ℝ) (p : Nat.Primes) (k : ℂ) : ℂ :=
  1 + (1 - (hymanReciprocalPrime p : ℂ)) *
    ∑' a : ℕ, (hymanReciprocalPrime p : ℂ) ^ (a + 1) * (hymanPhase τ p (a + 1) k - 1)

/-- The complex Euler coefficient including the factor `(1 + iτk)⁻¹`. -/
noncomputable def hymanCoefficient (τ : ℝ) (k : ℂ) : ℂ :=
  (∏' p : Nat.Primes, hymanLocalFactor τ p k) / (1 + (τ : ℂ) * Complex.I * k)

/-- The coefficient of the real-parameter formula at frequency `τ`. -/
noncomputable def hymanRealCoefficient (τ k : ℝ) : ℂ :=
  (∏' p : Nat.Primes, (1 - 1 / (p.val : ℂ)) *
    ∑' a : ℕ, (hymanRealGeometricSum p a k : ℂ) ^ ((τ : ℂ) * Complex.I) /
      (p.val : ℂ) ^ a) / (1 + (τ : ℂ) * Complex.I * (k : ℂ))

noncomputable def hymanMainTerm (τ : ℝ) (N : ℕ) (k : ℂ) : ℂ :=
  Complex.exp ((τ : ℂ) * Complex.I * k * (Real.log (N : ℝ) : ℂ)) * hymanCoefficient τ k

/-- Fixed-frequency case of Hyman's continuation question, arXiv:2612.00707v1, §9.3. -/
def wishpool_target_prop : Prop :=
  ∀ (τ : ℝ) (N : ℕ), 0 < N →
    AnalyticOnNhd ℂ (hymanCoefficient τ) hymanRightHalfPlane ∧
    AnalyticOnNhd ℂ (hymanMainTerm τ N) hymanRightHalfPlane ∧
    (∀ k : ℝ, 0 < k → hymanCoefficient τ (k : ℂ) = hymanRealCoefficient τ k) ∧
    (∀ k : ℝ, 0 < k → hymanMainTerm τ N (k : ℂ) =
      Complex.exp ((τ : ℂ) * Complex.I * (k : ℂ) * (Real.log (N : ℝ) : ℂ)) *
        hymanRealCoefficient τ k)
