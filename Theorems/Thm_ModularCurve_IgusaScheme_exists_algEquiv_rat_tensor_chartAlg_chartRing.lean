module
public import Mathlib
public import Definitions.Def_ModularCurve_IgusaScheme
public import Definitions.Def_JacJ1_ChartAlgebra
public import P2M.Util
public import P2M.Sol.S_ModularCurve_IgusaScheme_exists_algEquiv_rat_tensor_chartAlg_chartRing
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct
open ModularCurve ModularCurve.IgusaScheme

theorem ModularCurve.IgusaScheme.exists_algEquiv_rat_tensor_chartAlg_chartRing
    (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime] (S : Set ↥(modularFunctionFieldFull N)) :
    ∃ e : ℚ ⊗[↥(GaloisRep.ratLocalizedAt ℓ)] ↥(chartAlg N ℓ S) ≃ₐ[ℚ]
        ↥(AlgebraicCurve.CurveModel.chartRing ℚ S),
      ∀ (q : ℚ) (b : ↥(chartAlg N ℓ S)),
        ((e (q ⊗ₜ b) : ↥(AlgebraicCurve.CurveModel.chartRing ℚ S)) : ↥(modularFunctionFieldFull N))
          = q • (b : ↥(modularFunctionFieldFull N)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_IgusaScheme_exists_algEquiv_rat_tensor_chartAlg_chartRing.solution
