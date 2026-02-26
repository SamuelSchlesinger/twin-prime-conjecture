import Mathlib.Data.Nat.Prime.Basic

namespace TwinPrime

/-- `p` begins a twin-prime pair. -/
def IsTwinPrimeAt (p : Nat) : Prop :=
  Nat.Prime p ∧ Nat.Prime (p + 2)

/-- Explicit ordered pair form of a twin-prime witness. -/
def IsTwinPrimePair (p q : Nat) : Prop :=
  Nat.Prime p ∧ Nat.Prime q ∧ q = p + 2

/-- There is a twin-prime starter at least `N`. -/
def HasTwinPrimeFrom (N : Nat) : Prop :=
  ∃ p : Nat, N ≤ p ∧ IsTwinPrimeAt p

/-- There is a twin-prime starter at most `N`. -/
def HasTwinPrimeUpTo (N : Nat) : Prop :=
  ∃ p : Nat, p ≤ N ∧ IsTwinPrimeAt p

instance instDecidableIsTwinPrimeAt (p : Nat) :
    Decidable (IsTwinPrimeAt p) := by
  unfold IsTwinPrimeAt
  infer_instance

instance instDecidableIsTwinPrimePair (p q : Nat) :
    Decidable (IsTwinPrimePair p q) := by
  unfold IsTwinPrimePair
  infer_instance

end TwinPrime
