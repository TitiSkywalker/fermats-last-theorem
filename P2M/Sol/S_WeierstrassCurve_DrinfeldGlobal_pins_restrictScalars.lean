module
public import Definitions.Def_ModularCurve_LevelModuliPackage
public import Definitions.Def_ModularCurve_LevelModuliPackageAbs
public import Definitions.Def_ModularCurve_WeierstrassLevelModuliDatum
public import Definitions.Def_ModularCurve_WeierstrassLevelComponents
public import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
public import Definitions.Def_WeierstrassCurve_DrinfeldTransportPin
public import Definitions.Def_WeierstrassCurve_SectionAtOrigin
public import Definitions.Def_WeierstrassCurve_DrinfeldLevelFunctor
public import Definitions.Def_WeierstrassCurve_DrinfeldLevelFunctorRestrict
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_pins_restrictScalars

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal ModularCurve

theorem solution
    (A₀ : Type u) [CommRing A₀] (A : Type u) [CommRing A] [Algebra A₀ A] (q : ℕ)
    (𝒢₀ : GroupLaws A₀) (h𝒢₀ : 𝒢₀.IsChordTangent) (h𝒢O₀ : 𝒢₀.IsOriginIdentity)
    (𝒯₀ : LevelTransport A₀ 𝒢₀ q) (h𝒯₀ : 𝒯₀.IsSectionTransport)
    (hCO₀ : ∀ (T T' : Type u) [CommRing T] [Algebra A₀ T] [CommRing T'] [Algebra A₀ T'] (f : T →ₐ[A₀] T')
      (W : WeierstrassCurve.Projective T),
      ∃ (φ : projModelGradingCR W →+*ᵍ projModelGradingCR (W.map f.toRingHom))
        (_ : HomogeneousIdeal.irrelevant (projModelGradingCR (W.map f.toRingHom)) ≤
          (HomogeneousIdeal.irrelevant (projModelGradingCR W)).map φ),
        IsCoefficientHom W f.toRingHom φ) :
    (𝒢₀.restrictScalars A).IsChordTangent ∧ (𝒢₀.restrictScalars A).IsOriginIdentity ∧
    (𝒯₀.restrictScalars A).IsSectionTransport ∧
    (∀ (T T' : Type u) [CommRing T] [Algebra A T] [CommRing T'] [Algebra A T'] (f : T →ₐ[A] T')
      (W : WeierstrassCurve.Projective T),
      ∃ (φ : projModelGradingCR W →+*ᵍ projModelGradingCR (W.map f.toRingHom))
        (_ : HomogeneousIdeal.irrelevant (projModelGradingCR (W.map f.toRingHom)) ≤
          (HomogeneousIdeal.irrelevant (projModelGradingCR W)).map φ),
        IsCoefficientHom W f.toRingHom φ) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩, ?_⟩
  · intro T _ _ W hΔ
    letI : Algebra A₀ T := algebraRestrict A₀ A T
    exact h𝒢₀ T W hΔ
  · intro T _ _ W hΔ
    letI : Algebra A₀ T := algebraRestrict A₀ A T
    exact h𝒢O₀ T W hΔ
  · intro T _ _ C x
    letI : Algebra A₀ T := algebraRestrict A₀ A T
    exact h𝒯₀.1 T C x
  · intro T T' _ _ _ _ f x
    letI : Algebra A₀ T := algebraRestrict A₀ A T
    letI : Algebra A₀ T' := algebraRestrict A₀ A T'
    exact h𝒯₀.2 T T' (algHomRestrict A₀ A f) x
  · intro T T' _ _ _ _ f W
    letI : Algebra A₀ T := algebraRestrict A₀ A T
    letI : Algebra A₀ T' := algebraRestrict A₀ A T'
    exact hCO₀ T T' (algHomRestrict A₀ A f) W
