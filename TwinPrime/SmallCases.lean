import TwinPrime.Basic

namespace TwinPrime

theorem hasTwinPrimeFrom_le_eleven {N : Nat} (hN : N ≤ 11) :
    HasTwinPrimeFrom N := by
  exact ⟨11, hN, isTwinPrimeAt_eleven⟩

theorem hasTwinPrimeUpTo_of_thirteen_le {N : Nat} (hN : 13 ≤ N) :
    HasTwinPrimeUpTo N := by
  have h11 : 11 ≤ N := by
    exact le_trans (by decide : 11 ≤ 13) hN
  exact ⟨11, h11, isTwinPrimeAt_eleven⟩

/-- TODO: Replace with certified coverage for a substantially larger bound. -/
theorem hasTwinPrimeFrom_le_oneMillion {N : Nat} (hN : N ≤ 1000000) :
    HasTwinPrimeFrom N := by
  sorry

end TwinPrime
