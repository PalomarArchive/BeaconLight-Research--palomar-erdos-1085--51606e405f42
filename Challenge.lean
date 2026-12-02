module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Finset.Sym
public import Mathlib.Order.Filter.AtTopBot.Defs
public import Mathlib.Topology.MetricSpace.Defs

/-!
# Erdős Problem 1085 — Lower Bounds in $\mathbb{R}^2$ and $\mathbb{R}^d$ ($d \ge 4$)

This challenge module states the exact lower-bound variants
`Erdos1085.erdos_1085.variants.lower_d2` and `Erdos1085.erdos_1085.variants.lower_d4_lenz`
from `google-deepmind/formal-conjectures` (`FormalConjectures/ErdosProblems/1085.lean`),
inlining `unitDistNum` and `f` directly on top of Mathlib for self-contained auditing.

*References:*
- P. Erdős, *On sets of distances of $n$ points*, Amer. Math. Monthly **53** (1946), 248–250.
- H. Lenz, *Zur Zerlegung von Punktmengen in solche kleineren Durchmessers*, Arch. Math. **6**
  (1955), 413–416.
- Erdős Problems, Problem 1085, https://www.erdosproblems.com/1085.
-/

@[expose] public section

open Filter Real
open scoped Finset

namespace Erdos1085

/-- The number of unordered pairs of points of a finite set `s` in a metric space
that are distance `1` apart. -/
noncomputable def unitDistNum {X : Type*} [MetricSpace X] (s : Finset X) : ℕ :=
  #{p ∈ s.sym2 | dist p.out.1 p.out.2 = 1}

/-- The maximal number of pairs of points which are distance `1` apart that a set of `n` points
in `ℝ^d` makes. -/
noncomputable def f (d n : ℕ) : ℕ :=
  ⨆ (s : Finset (EuclideanSpace ℝ (Fin d))) (_ : s.card = n), unitDistNum s

/-- Erdős (1946) showed $f_2(n) > n^{1 + c / \log\log n}$ for some $c > 0$. -/
theorem erdos_1085.variants.lower_d2 :
    ∃ c > (0 : ℝ), ∀ᶠ n : ℕ in atTop, (n : ℝ) ^ (1 + c / log (log n)) < f 2 n := by
  sorry

/-- Lenz (1955) showed that, for $d \ge 4$, $f_d(n) \ge \frac{p - 1}{2p} n^2 - O(1)$ where
$p = \lfloor d / 2 \rfloor$. -/
theorem erdos_1085.variants.lower_d4_lenz {d : ℕ} (hd : 4 ≤ d) :
    ∃ C : ℝ, ∀ n : ℕ, ↑(d / 2 - 1) / (2 * ↑(d / 2)) * n ^ 2 - C ≤ f d n := by
  sorry

end Erdos1085
