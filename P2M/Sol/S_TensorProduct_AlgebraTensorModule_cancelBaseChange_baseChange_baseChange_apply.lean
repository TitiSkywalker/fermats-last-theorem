module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TensorProduct_AlgebraTensorModule_cancelBaseChange_baseChange_baseChange_apply

open scoped TensorProduct

open TensorProduct.AlgebraTensorModule (cancelBaseChange cancelBaseChange_tmul) in

theorem solution
    (q : ℕ) [Fact q.Prime] (Λ : Type) [AddCommGroup Λ] (f : Λ →ₗ[ℤ] Λ)
    (x : ℚ_[q] ⊗[ℤ_[q]] (ℤ_[q] ⊗[ℤ] Λ)) :
    cancelBaseChange ℤ ℤ_[q] ℚ_[q] ℚ_[q] Λ (((f.baseChange ℤ_[q]).baseChange ℚ_[q]) x) =
      (f.baseChange ℚ_[q]) (cancelBaseChange ℤ ℤ_[q] ℚ_[q] ℚ_[q] Λ x) := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul a y =>
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul b l =>
      simp [LinearMap.baseChange_tmul]
    | add y z hy hz =>
      rw [TensorProduct.tmul_add, map_add, map_add, map_add, map_add, hy, hz]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]

end S_TensorProduct_AlgebraTensorModule_cancelBaseChange_baseChange_baseChange_apply
end P2MW
end

-- merged from Theorems/Thm_TensorProduct_AlgebraTensorModule_cancelBaseChange_baseChange_baseChange_apply.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct

theorem TensorProduct.AlgebraTensorModule.cancelBaseChange_baseChange_baseChange_apply
    (q : ℕ) [Fact q.Prime] (Λ : Type) [AddCommGroup Λ] (f : Λ →ₗ[ℤ] Λ)
    (x : ℚ_[q] ⊗[ℤ_[q]] (ℤ_[q] ⊗[ℤ] Λ)) :
    cancelBaseChange ℤ ℤ_[q] ℚ_[q] ℚ_[q] Λ (((f.baseChange ℤ_[q]).baseChange ℚ_[q]) x) =
      (f.baseChange ℚ_[q]) (cancelBaseChange ℤ ℤ_[q] ℚ_[q] ℚ_[q] Λ x) := by p2m_exact_reverting @_root_.P2MW.S_TensorProduct_AlgebraTensorModule_cancelBaseChange_baseChange_baseChange_apply.solution

end
