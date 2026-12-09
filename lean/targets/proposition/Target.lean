import Mathlib

open scoped BigOperators

/-- The coordinate probabilities sorted in descending order. -/
noncomputable def ZoroaStrongDominance.desc {N : ℕ} (x : Fin N → ℝ) : List ℝ :=
  (List.ofFn x).mergeSort (fun a b => decide (b ≤ a))

noncomputable def ZoroaStrongDominance.prefixSum (xs : List ℝ) (k : ℕ) : ℝ :=
  (xs.take k).sum

/-- Majorization with the direction `x ≺ y` of Definition 6.1. -/
def ZoroaStrongDominance.moreMixed {N : ℕ} (x y : Fin N → ℝ) : Prop :=
  (∀ k < N,
    ZoroaStrongDominance.prefixSum (ZoroaStrongDominance.desc x) k ≤
      ZoroaStrongDominance.prefixSum (ZoroaStrongDominance.desc y) k) ∧
  ZoroaStrongDominance.prefixSum (ZoroaStrongDominance.desc x) N =
    ZoroaStrongDominance.prefixSum (ZoroaStrongDominance.desc y) N

/-- The probability of exactly `k` distinct labels in `n` independent draws. -/
noncomputable def ZoroaStrongDominance.distinctCountPMF {N : ℕ}
    (p : Convexity.StdSimplex ℝ (Fin N)) (n k : ℕ) : ℝ :=
  ∑ w : Fin n → Fin N,
    if (Finset.univ.image w).card = k then ∏ j : Fin n, p.weights (w j) else 0

/-- Definition 8.2 for natural-valued random variables. -/
def ZoroaStrongDominance.StronglyDominates (a b : ℕ → ℝ) : Prop :=
  ∃ c : ℝ, ∀ k : ℕ,
    ((k : ℝ) ≤ c → a k ≤ b k) ∧
    (c < (k : ℝ) → b k ≤ a k)

/-- The conjecture following Definition 8.2 in arXiv:1608.00155v1, §8, p. 30. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, ∀ n : ℕ, 0 < N → 0 < n →
    ∀ p : Convexity.StdSimplex ℝ (Fin N), ∀ q : Convexity.StdSimplex ℝ (Fin N),
      ZoroaStrongDominance.moreMixed (fun i => p.weights i) (fun i => q.weights i) →
        ZoroaStrongDominance.StronglyDominates
          (ZoroaStrongDominance.distinctCountPMF p n) (ZoroaStrongDominance.distinctCountPMF q n)
