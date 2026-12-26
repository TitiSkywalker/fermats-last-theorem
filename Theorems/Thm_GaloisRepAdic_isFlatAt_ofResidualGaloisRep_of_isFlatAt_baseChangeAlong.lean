module
public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_GaloisRepAdic_isFlatAt_ofResidualGaloisRep_of_isFlatAt_baseChangeAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instIsScalarTowerTensorProduct_definitions
attribute [-simp] closureCounit_apply genericFibreAlgHom_tmul tensorInclusion_closureComul coe_closureAntipode_apply tensorToGenericFibre_tmul tensorInclusion_tmul mem_flatClosure_iff

set_option autoImplicit false

theorem GaloisRepAdic.isFlatAt_ofResidualGaloisRep_of_isFlatAt_baseChangeAlong
    {k₀ k : Type} [Field k₀] [Field k] (φ : k₀ →+* k) (ρ : ResidualGaloisRep k₀) (p : ℕ)
    (h : (GaloisRepAdic.ofResidualGaloisRep (ρ.baseChangeAlong φ)).IsFlatAt p) :
    (GaloisRepAdic.ofResidualGaloisRep ρ).IsFlatAt p := by p2m_exact_reverting @_root_.P2MW.S_GaloisRepAdic_isFlatAt_ofResidualGaloisRep_of_isFlatAt_baseChangeAlong.solution
