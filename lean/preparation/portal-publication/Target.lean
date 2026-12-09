import Mathlib

open scoped BigOperators

/-- Probability vectors on a finite alphabet, including the boundary of the simplex. -/
def hansonJSProbability {d : ℕ} (p : Fin d → ℝ) : Prop :=
  (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1

/-- Jensen–Shannon divergence in natural logarithms, with zero-weight terms vanishing. -/
noncomputable def hansonJensenShannon {d : ℕ} (p q : Fin d → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∑ i, (p i * Real.log (2 * p i / (p i + q i)) +
    q i * Real.log (2 * q i / (p i + q i)))

/-- Decreasing rearrangement with multiplicity. -/
noncomputable def hansonJSDescending {d : ℕ} (p : Fin d → ℝ) : List ℝ :=
  (List.ofFn p).mergeSort (fun a b => decide (b ≤ a))

noncomputable def hansonJSPrefixSum (xs : List ℝ) (k : ℕ) : ℝ :=
  (xs.take k).sum

/-- The relation `r ≺ q` in equation (2.3). -/
def hansonJSMajorized {d : ℕ} (r q : Fin d → ℝ) : Prop :=
  (∀ k < d, hansonJSPrefixSum (hansonJSDescending r) k ≤
    hansonJSPrefixSum (hansonJSDescending q) k) ∧
  hansonJSPrefixSum (hansonJSDescending r) d =
    hansonJSPrefixSum (hansonJSDescending q) d

/-- The majorization-minimizer clause of equation (3.1). -/
def hansonJSIsMajorizationMinimizer {d : ℕ} (B : Set (Fin d → ℝ)) (r : Fin d → ℝ) : Prop :=
  r ∈ B ∧ ∀ q ∈ B, hansonJSMajorized r q

/-- Chapter 8, Question 1 for closed square-root Jensen–Shannon balls. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (p : Fin d → ℝ), hansonJSProbability p → ∀ t : ℝ, 0 < t →
    ∃ r, hansonJSIsMajorizationMinimizer {q | hansonJSProbability q ∧
      hansonJensenShannon p q ≤ t} r
