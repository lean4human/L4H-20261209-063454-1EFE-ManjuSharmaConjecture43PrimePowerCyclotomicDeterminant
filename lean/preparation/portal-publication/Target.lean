import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic

/-- The determinant up to sign in Manju–Sharma, arXiv:2412.03507v2, Conjecture 4.3. -/
def wishpool_target_prop : Prop :=
  ∀ (p k : ℕ), p.Prime → 2 ≤ k →
  ∀ (K : Type) [Field K] [NumberField K] [IsCyclotomicExtension {p ^ k} ℚ K]
    [NeZero (p ^ k)] (ζ : K) (hζ : IsPrimitiveRoot ζ (p ^ k)),
  let O := NumberField.RingOfIntegers K
  let z := hζ.toInteger
  ∀ (pb : PowerBasis ℤ O), pb.gen = z → pb.dim = p ^ (k - 1) * (p - 1) →
  ∀ (σ τ : O →ₐ[ℤ] O), σ ≠ τ →
  ∀ (u v e m : ℕ),
    u < p ^ k → v < p ^ k → Nat.Coprime u (p ^ k) → Nat.Coprime v (p ^ k) →
    σ z = z ^ u → τ z = z ^ v → 0 < m → ¬ p ∣ m → v = u + p ^ e * m →
    (Algebra.leftMulMatrix pb.basis (τ z - σ z)).det.natAbs = p ^ (p ^ e)
