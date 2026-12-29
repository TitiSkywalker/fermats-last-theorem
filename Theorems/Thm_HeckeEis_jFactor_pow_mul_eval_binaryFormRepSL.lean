module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_HeckeEis_EichlerIntegral
public import P2M.Util
public import P2M.Sol.S_HeckeEis_jFactor_pow_mul_eval_binaryFormRepSL
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Manifold MatrixGroups ModularForm

theorem HeckeEis.jFactor_pow_mul_eval_binaryFormRepSL (n : ℕ) (g : SL(2, ℤ)) (τ : UpperHalfPlane)
    (P : ↥(HeckeEis.BinaryForm ℂ n)) :
    HeckeEis.jFactor g τ ^ n * MvPolynomial.eval ![(1 : ℂ), -(((g • τ : UpperHalfPlane)) : ℂ)]
        ((HeckeEis.binaryFormRepSL ℂ n g P : ↥(HeckeEis.BinaryForm ℂ n)) : MvPolynomial (Fin 2) ℂ)
      = MvPolynomial.eval ![(1 : ℂ), -(τ : ℂ)] (P : MvPolynomial (Fin 2) ℂ) := by p2m_exact_reverting @_root_.P2MW.S_HeckeEis_jFactor_pow_mul_eval_binaryFormRepSL.solution
