# Erdős Problem 1085: Planar and High-Dimensional Unit-Distance Lower Bounds

Machine-checked Lean 4 / Mathlib formalization of the two classical lower bounds for [Erdős Problem 1085](https://www.erdosproblems.com/1085), structured for verification by the [Palomar Registry](https://palomar-registry.org).

## Theorems Formalized

Both statements match `FormalConjectures/ErdosProblems/1085.lean` in [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures) verbatim (with `unitDistNum` and `f` inlined directly on top of Mathlib in `Challenge.lean`):

1. **`Erdos1085.erdos_1085.variants.lower_d2`** (Erdős, 1946):
   $$\exists c > 0,\ \forall^\infty n \in \mathbb{N},\ n^{1 + c / \log\log n} < f_2(n).$$
   Proved in `Erdos1085/LowerD2.lean` via Gaussian-integer prime splitting for primes $p \equiv 1 \pmod 4$, an elementary Gauss circle bound via Lebesgue measure on $\mathbb{C}$, Mertens' theorem for $p \equiv 1 \pmod 4$, and a scaled integer-lattice construction.

2. **`Erdos1085.erdos_1085.variants.lower_d4_lenz`** (Lenz, 1955):
   $$\forall d \ge 4,\ \exists C \in \mathbb{R},\ \forall n \in \mathbb{N},\ \frac{p - 1}{2p} n^2 - C \le f_d(n), \quad p = \lfloor d / 2 \rfloor.$$
   Proved in `Erdos1085/LowerD4Lenz.lean` via a balanced Turán partition across $p = \lfloor d / 2 \rfloor$ pairwise orthogonal circles of radius $1/\sqrt{2}$ in $\mathbb{R}^d$ (with explicit constant $C = p / 8$).

## Repository Layout

- `Challenge.lean` — Minimal Mathlib-only statement surface (with `sorry` placeholders).
- `Solution.lean` — Thin re-export of the completed proofs from `Erdos1085`.
- `Erdos1085/Defs.lean` — Shared definitions (`unitDistNum`, `f`) and elementary helpers.
- `Erdos1085/LowerD2.lean` — Full proof of `erdos_1085.variants.lower_d2`.
- `Erdos1085/LowerD4Lenz.lean` — Full proof of `erdos_1085.variants.lower_d4_lenz` (plus the $8 \mid n$ inscribed-square refinement in $\mathbb{R}^4$).
- `comparator.json` — Palomar Comparator configuration targeting both theorems under standard axioms (`propext`, `Quot.sound`, `Classical.choice`).
- `formalization.yaml` — `formalization.yaml` v0.4 metadata.

## Building

```bash
lake exe cache get
lake --wfail build Challenge Solution
```
