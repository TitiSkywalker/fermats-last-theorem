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
public import P2M.Sol.S_GaloisRep_DeformationRingData_surjective_of_isEquiv_baseChangeAlong_of_isOfType_quotient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point
theorem GaloisRep.DeformationRingData.surjective_of_isEquiv_baseChangeAlong_of_isOfType_quotient
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    [IsAdicComplete (IsLocalRing.maximalIdeal 𝒪) 𝒪] [Finite (IsLocalRing.ResidueField 𝒪)]
    {ρbar : ResidualGaloisRep (IsLocalRing.ResidueField 𝒪)}
    {𝒟₀ 𝒟' : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A], GaloisRepAdic A → Prop}
    (D₀ : GaloisRep.DeformationRingData 𝒪 ρbar 𝒟₀) (D' : GaloisRep.DeformationRingData 𝒪 ρbar 𝒟')
    (θ : D'.R →ₐ[𝒪] D₀.R) (hθ : IsLocalHom (θ : D'.R →+* D₀.R))
    (hθρ : (D'.ρ.baseChangeAlong (θ : D'.R →+* D₀.R) hθ).IsEquiv D₀.ρ)
    (hB : ∀ [IsLocalRing (D'.R ⧸ RingHom.ker (θ : D'.R →+* D₀.R))]
        (hmk : IsLocalHom (Ideal.Quotient.mk (RingHom.ker (θ : D'.R →+* D₀.R)))),
        𝒟₀ (D'.ρ.baseChangeAlong (Ideal.Quotient.mk (RingHom.ker (θ : D'.R →+* D₀.R))) hmk)) :
    Function.Surjective θ := by p2m_exact_reverting @_root_.P2MW.S_GaloisRep_DeformationRingData_surjective_of_isEquiv_baseChangeAlong_of_isOfType_quotient.solution
