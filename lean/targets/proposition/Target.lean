import Mathlib

/-- No element is a sum of two or more distinct other elements. -/
def E790.distinctSubsetSumFree (B : Finset ℤ) : Prop :=
  ∀ a ∈ B, ∀ S : Finset ℤ,
    S ⊆ B.erase a → 2 ≤ S.card → Finset.sum S (fun x => x) ≠ a

/-- Every n-element set contains a subset of the required size. -/
def E790.guarantees (n k : ℕ) : Prop :=
  ∀ A : Finset ℤ, A.card = n →
    ∃ B : Finset ℤ, B ⊆ A ∧ E790.distinctSubsetSumFree B ∧ k ≤ B.card

/-- The largest guaranteed size among subsets of n-element sets. -/
noncomputable def E790.l (n : ℕ) : ℕ := by
  classical
  exact Nat.findGreatest (E790.guarantees n) n

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    (E790.l n : ℝ) < Real.rpow (n : ℝ) (1 - c)
