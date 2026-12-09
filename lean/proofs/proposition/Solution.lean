import Target

theorem wishpool_solution : wishpool_target_prop := by
  intro p k hp hk
  obtain ⟨r, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k ≠ 0)
  intro K _ _ _ _ ζ hζ
  dsimp only
  intro pb _ _ σ τ _ u v e m _ hv _ _ hσ hτ hm hpm huv
  change v < p ^ (r + 1) at hv
  have he : e ≤ r := by
    by_contra! h
    have hpow : p ^ (r + 1) ≤ p ^ e := Nat.pow_le_pow_right hp.pos h
    have hmul : p ^ e ≤ p ^ e * m := Nat.le_mul_of_pos_right _ hm
    omega
  let _ : Fact p.Prime := ⟨hp⟩
  have hirr := Polynomial.cyclotomic.irreducible_rat (pow_pos hp.pos (r + 1))
  have hn : p ^ (r + 1) ≠ 2 := by
    have hpow : p ^ 2 ≤ p ^ (r + 1) := Nat.pow_le_pow_right hp.pos hk
    have hfour : 4 ≤ p ^ 2 := Nat.pow_le_pow_left hp.two_le 2
    omega
  have hζnorm : Algebra.norm ℚ ζ = 1 := hζ.norm_eq_one hn hirr
  have hm_coprime : m.Coprime (p ^ (r + 1)) :=
    ((hp.coprime_iff_not_dvd.mpr hpm).symm).pow_right _
  have hηnorm : Algebra.norm ℚ ((ζ ^ m) ^ (p ^ e) - 1) = (p : ℚ) ^ (p ^ e) :=
    (hζ.pow_of_coprime m hm_coprime).norm_pow_sub_one_eq_prime_pow_of_ne_zero
      hirr he (by omega)
  rw [← Algebra.norm_eq_matrix_det, hσ, hτ]
  have hnorm : Algebra.norm ℤ (hζ.toInteger ^ v - hζ.toInteger ^ u) = (p : ℤ) ^ (p ^ e) := by
    apply (Int.cast_inj (α := ℚ)).mp
    rw [Algebra.coe_norm_int, Int.cast_pow, Int.cast_natCast]
    simp only [map_sub, map_pow]
    change Algebra.norm ℚ (ζ ^ v - ζ ^ u) = _
    rw [huv, pow_add, mul_comm (p ^ e) m, pow_mul, ← mul_sub_one,
      map_mul, map_pow, hζnorm, one_pow, one_mul, hηnorm]
  simp [hnorm, Int.natAbs_pow]
