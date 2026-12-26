module
public import Mathlib
public import Definitions.Def_GaloisRep_LocalConditions
public import Definitions.Def_GaloisRep_ComplexConjugation
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_det_complexConjugation_eq_neg_one_of_detIsCyclotomic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem ResidualGaloisRep.det_complexConjugation_eq_neg_one_of_detIsCyclotomic
    {k : Type} [Field k] (p : ℕ) [Fact p.Prime] (ρbar : ResidualGaloisRep k)
    (hdet : (GaloisRepAdic.ofResidualGaloisRep ρbar).DetIsCyclotomic p) :
    LinearMap.det (ρbar.ρ complexConjugation) = -1 := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_det_complexConjugation_eq_neg_one_of_detIsCyclotomic.solution
