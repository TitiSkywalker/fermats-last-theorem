module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Definitions.Def_AlgebraicCurve_AdelicIndex
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_ModularCurve_CanonicalDivisor
public import Definitions.Def_AlgebraicCurve_CanonicalDivisor
public import Definitions.Def_AlgebraicCurve_LocalResidue
public import Definitions.Def_AlgebraicCurve_WeilOfKaehler
public import Definitions.Def_AlgebraicCurve_RegularDifferentials
public import Definitions.Def_AlgebraicCurve_CechSectionsOfDivisor
public import Definitions.Def_AlgebraicCurve_SerrePairing
public import Definitions.Def_AlgebraicCurve_Correspondence
public import Definitions.Def_AlgebraicCurve_DifferentialPushPull
public import Definitions.Def_AlgebraicCurve_CechH1PushPull
public import Definitions.Def_AlgebraicCurve_FibreResidueIdentityAlong
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_serrePairing_pullbackAlong_eq_serrePairing_traceAlong
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open KaehlerDifferential
namespace AlgebraicCurve
theorem serrePairing_pullbackAlong_eq_serrePairing_traceAlong
    {K : Type*} {F : Type*} {F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
    [HasCanonicalLocalResidueKStar K F] [HasCanonicalLocalResidueKStar K F']
    [∀ v : Place K F, v.DCoordGenerates] [∀ w : Place K F', w.DCoordGenerates]
    [Nontrivial Ω[F⁄K]] [Nontrivial Ω[F'⁄K]]
    [HasCanonicalDivisor (K := K) (F := F)] [HasCanonicalDivisor (K := K) (F := F')]
    [HasPrincipalDivisors K F] [HasPrincipalDivisors K F']
    (hRT : ResidueTheorem K F) (hRT' : ResidueTheorem K F')
    (φ : F →ₐ[K] F') (hφ : φ.toRingHom.IsIntegral) (htr : TraceIntegralAlong φ hφ)
    (hfib : FibreResidueIdentityAlong φ hφ)
    {S₀ S₁ : Set (Place K F)} (hcover : S₀ ∪ S₁ = Set.univ)
    (ω : ↥(regularDifferentials K F))
    (hω' : Differential.pullbackAlong φ (ω : Ω[F⁄K]) ∈ regularDifferentials K F')
    (x' : cechH1 ((Place.restrictAlong φ hφ) ⁻¹' S₀) ((Place.restrictAlong φ hφ) ⁻¹' S₁) (0 : Divisor K F')) :
    serrePairing hRT' (preimage_restrictAlong_union_eq_univ φ hφ hcover)
        ⟨Differential.pullbackAlong φ (ω : Ω[F⁄K]), hω'⟩ x'
      = serrePairing hRT hcover ω (cechH1.traceAlong φ hφ htr S₀ S₁ x') := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_serrePairing_pullbackAlong_eq_serrePairing_traceAlong.solution
end AlgebraicCurve
