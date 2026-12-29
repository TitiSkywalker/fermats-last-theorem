module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_Velu
public import Definitions.Def_WeierstrassCurve_KernelPolynomial
public import Definitions.Def_WeierstrassCurve_KohelQuotient
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_kohelQuotient_kernelPolynomial_eq_veluQuotient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem WeierstrassCurve.kohelQuotient_kernelPolynomial_eq_veluQuotient
    {R : Type*} [CommRing R] (W : WeierstrassCurve R) (S : Finset (R × R))
    (hS : ∀ P ∈ S, W.toAffine.Equation P.1 P.2) :
    W.kohelQuotient (WeierstrassCurve.kernelPolynomial S) = W.veluQuotient S := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_kohelQuotient_kernelPolynomial_eq_veluQuotient.solution
