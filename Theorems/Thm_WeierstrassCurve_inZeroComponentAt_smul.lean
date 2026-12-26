module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_FLTPrelim_GaloisRep
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_EllipticCurve_ZeroComponentAt
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_inZeroComponentAt_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem WeierstrassCurve.inZeroComponentAt_smul
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)} (hσ : σ ∈ A.decompositionSubgroup ℚ)
    {P : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point}
    (hP : W.InZeroComponentAt A P) : W.InZeroComponentAt A (σ • P) := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_inZeroComponentAt_smul.solution
