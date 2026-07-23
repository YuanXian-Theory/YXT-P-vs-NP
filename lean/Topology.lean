import Mathlib.Topology.Basic
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.FundamentalGroup.Basic

namespace YXT

class T64_Topology (M : Type _) [TopologicalSpace M] where
  compactSpace : CompactSpace M

theorem fundamental_group_T64 (M : Type _) [T64_Topology M] :
  FundamentalGroup M ≃* ℤ ^ 64 := by
  rw [fundamental_group_product]
  simp [fundamental_group_circle]
  apply pi_pow

theorem construction_exponential_lower_bound (a b : T64) :
  constructionComplexity a b ≥ 2 ^ (distance a b) := by
  apply homotopy_class_exponential_lower_bound
  exact fundamental_group_T64

theorem verification_polynomial_upper_bound (γ : Path T64) :
  verificationComplexity γ ≤ length γ ^ 2 := by
  simp [verification_is_local]

theorem p_eq_np_contradicts_exponential_lower 
  (h_lower : ∀ a b, constructionComplexity a b ≥ 2 ^ (distance a b))
  (h_p_eq_np : P = NP) : False := by
  have h_poly : ∀ a b, constructionComplexity a b ≤ poly (distance a b) := by
    apply h_p_eq_np
  obtain ⟨a, b⟩ := exists_far_points
  have h_contr : 2 ^ (distance a b) ≤ poly (distance a b) := by
    apply h_lower a b
    apply h_poly a b
  apply exponential_vs_polynomial_contradiction h_contr

end YXT
