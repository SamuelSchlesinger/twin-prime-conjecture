# Twin Prime Conjecture

A Lean 4 formalization scaffold for the twin prime conjecture.

## The Conjecture

For every threshold `N`, there exists a prime `p >= N` such that `p + 2` is also prime.

In Lean:

`forall N : Nat, HasTwinPrimeFrom N`.

## Structure

| Module | Contents | TODO status |
|--------|----------|-------------|
| `TwinPrime.Defs` | Core predicates (`IsTwinPrimeAt`, `HasTwinPrimeFrom`) | complete |
| `TwinPrime.Basic` | Small explicit examples and TODO structural lemmas | TODOs present |
| `TwinPrime.SmallCases` | Simple finite-threshold results + TODO bound extension | TODOs present |
| `TwinPrime.Conjecture` | Main open statement and infinite-set reformulation target | TODOs present |

## Build

```sh
lake update && lake build
```
