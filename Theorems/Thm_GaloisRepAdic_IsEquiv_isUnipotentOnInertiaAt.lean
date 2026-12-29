module
public import Definitions.Def_GaloisRep_DeformationRingData
public import Definitions.Def_CuspForm_HeckeGaloisRepDatum
public import Definitions.Def_CuspForm_HeckeLocal
public import Definitions.Def_FLTPrelim_ModularRep
public import Definitions.Def_GaloisRep_LocalConditions
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_EllipticCurve_TateModule
public import Definitions.Def_Algebra_PatchingDatum
public import Mathlib.RingTheory.Ideal.Cotangent
public import Mathlib.RingTheory.Length
public import P2M.Sol.S_GaloisRepAdic_IsEquiv_isUnipotentOnInertiaAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem GaloisRepAdic.IsEquiv.isUnipotentOnInertiaAt
    {𝒪 : Type} [CommRing 𝒪] {A : Type} [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    (q : ℕ) (ρ ρ' : GaloisRepAdic A) (h : ρ.IsEquiv ρ') :
    ρ.IsUnipotentOnInertiaAt q → ρ'.IsUnipotentOnInertiaAt q := by p2m_exact_reverting @_root_.P2MW.S_GaloisRepAdic_IsEquiv_isUnipotentOnInertiaAt.solution
