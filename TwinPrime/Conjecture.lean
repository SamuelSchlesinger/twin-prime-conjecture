import TwinPrime.Defs
import Mathlib.Data.Set.Finite.Basic

namespace TwinPrime

/--
Twin prime conjecture: for every threshold `N`, there is a twin-prime starter `p >= N`.
-/
theorem twin_prime_conjecture :
    ∀ N : Nat, HasTwinPrimeFrom N := by
  intro N
  sorry

/-- TODO: Prove equivalence between unbounded and infinite-set formulations. -/
theorem twin_prime_unbounded_iff_infinite :
    (∀ N : Nat, HasTwinPrimeFrom N) ↔ ({p : Nat | IsTwinPrimeAt p}).Infinite := by
  sorry

theorem infinitely_many_twin_primes :
    ({p : Nat | IsTwinPrimeAt p}).Infinite := by
  exact (twin_prime_unbounded_iff_infinite).1 twin_prime_conjecture

/-- TODO: Add quantitative consequences and asymptotic comparison statements. -/
theorem twin_prime_counting_lower_bound_todo :
    True := by
  sorry

end TwinPrime
