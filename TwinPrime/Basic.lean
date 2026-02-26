import TwinPrime.Defs

namespace TwinPrime

theorem isTwinPrimePair_iff {p q : Nat} :
    IsTwinPrimePair p q ↔ IsTwinPrimeAt p ∧ q = p + 2 := by
  constructor
  · intro h
    rcases h with ⟨hp, hq, hqeq⟩
    exact ⟨⟨hp, by simpa [hqeq] using hq⟩, hqeq⟩
  · intro h
    rcases h with ⟨hpAt, hqeq⟩
    rcases hpAt with ⟨hp, hp2⟩
    exact ⟨hp, by simpa [hqeq] using hp2, hqeq⟩

theorem isTwinPrimeAt_three : IsTwinPrimeAt 3 := by
  decide

theorem isTwinPrimeAt_five : IsTwinPrimeAt 5 := by
  decide

theorem isTwinPrimeAt_eleven : IsTwinPrimeAt 11 := by
  decide

theorem hasTwinPrimeFrom_zero : HasTwinPrimeFrom 0 := by
  exact ⟨3, by decide, isTwinPrimeAt_three⟩

theorem hasTwinPrimeFrom_three : HasTwinPrimeFrom 3 := by
  exact ⟨3, by decide, isTwinPrimeAt_three⟩

theorem hasTwinPrimeFrom_ten : HasTwinPrimeFrom 10 := by
  exact ⟨11, by decide, isTwinPrimeAt_eleven⟩

theorem IsTwinPrimeAt.left_prime {p : Nat} (h : IsTwinPrimeAt p) : Nat.Prime p :=
  h.1

theorem IsTwinPrimeAt.right_prime {p : Nat} (h : IsTwinPrimeAt p) : Nat.Prime (p + 2) :=
  h.2

/-- TODO: Show all nontrivial twin-prime starters are odd. -/
theorem odd_of_isTwinPrimeAt_of_two_lt {p : Nat}
    (hp2 : 2 < p) (h : IsTwinPrimeAt p) :
    Odd p := by
  sorry

/-- TODO: Show any sufficiently large twin-prime starter is `5 mod 6`. -/
theorem mod_six_of_large_twin_prime {p : Nat}
    (hp3 : 3 < p) (h : IsTwinPrimeAt p) :
    p % 6 = 5 := by
  sorry

/-- TODO: Develop sieve-style exclusions for candidate starters. -/
theorem finite_exclusion_criterion_todo :
    True := by
  sorry

end TwinPrime
