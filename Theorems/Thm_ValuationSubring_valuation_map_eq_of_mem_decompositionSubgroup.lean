module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_Ramification
public import P2M.Util
public import P2M.Sol.S_ValuationSubring_valuation_map_eq_of_mem_decompositionSubgroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem ValuationSubring.valuation_map_eq_of_mem_decompositionSubgroup (A : ValuationSubring (AlgebraicClosure ℚ)) {σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ} (hσ : σ ∈ A.decompositionSubgroup ℚ) (z : AlgebraicClosure ℚ) : A.valuation (σ z) = A.valuation z := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_valuation_map_eq_of_mem_decompositionSubgroup.solution
