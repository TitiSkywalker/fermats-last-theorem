module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_RiemannForm
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import Definitions.Def_AlgebraicGeometry_PolarisationPicZero
public import Definitions.Def_AlgebraicGeometry_ModulesTensorPowV2
public import Definitions.Def_AlgebraicGeometry_ModulesPullbackMonoidalV2
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Polarisation_nonempty_pullback_pullbackSymmetry_mumfordBundle_iso

set_option autoImplicit false

noncomputable section

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.RiemannForm AlgebraicGeometry.Polarisation"

namespace LBirigid

variable {R : Type} [CommRing R] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)

theorem pullbackSymmetry_hom_comp_addMor (hc : L.IsCommutative) :
    (pullbackSymmetry f f).hom ≫ addMor f L = addMor f L := by
  let σ := (pullbackSymmetry f f).hom
  have hσ : σ ≫ (pullback.fst f f ≫ f) = pullback.fst f f ≫ f := by
    rw [← Category.assoc, pullbackSymmetry_hom_comp_fst, ← pullback.condition]
  have hnat := L.mul_natural (pullback.fst f f ≫ f) (pullback.fst f f ≫ f) σ hσ
    ⟨pullback.fst f f, rfl⟩ ⟨pullback.snd f f, pullback.condition.symm⟩
  have e1 : schemeHomOverComp σ hσ ⟨pullback.fst f f, rfl⟩ = ⟨pullback.snd f f, pullback.condition.symm⟩ :=
    Subtype.ext (pullbackSymmetry_hom_comp_fst f f)
  have e2 : schemeHomOverComp σ hσ ⟨pullback.snd f f, pullback.condition.symm⟩ = ⟨pullback.fst f f, rfl⟩ :=
    Subtype.ext (pullbackSymmetry_hom_comp_snd f f)
  rw [e1, e2] at hnat
  exact (congrArg Subtype.val hnat).trans (congrArg Subtype.val (hc.mul_comm _ _ _))

theorem nonempty_pullback_pullbackSymmetry_mumfordBundle_iso (hc : L.IsCommutative) (𝓜 : A.Modules) :
    Nonempty ((Scheme.Modules.pullback (pullbackSymmetry f f).hom).obj (mumfordBundle f L 𝓜) ≅ mumfordBundle f L 𝓜) := by
  let σ := (pullbackSymmetry f f).hom
  let Ps := Scheme.Modules.pullback σ
  let D := Scheme.Modules.dual 𝓜
  refine ⟨?_⟩
  calc Ps.obj (mumfordBundle f L 𝓜)
      ≅ Ps.obj ((Scheme.Modules.pullback (addMor f L)).obj 𝓜) ⊗
          Ps.obj ((Scheme.Modules.pullback (pullback.fst f f)).obj D ⊗ (Scheme.Modules.pullback (pullback.snd f f)).obj D) :=
        Scheme.Modules.pullbackTensorObjIso σ _ _
    _ ≅ Ps.obj ((Scheme.Modules.pullback (addMor f L)).obj 𝓜) ⊗
          (Ps.obj ((Scheme.Modules.pullback (pullback.fst f f)).obj D) ⊗ Ps.obj ((Scheme.Modules.pullback (pullback.snd f f)).obj D)) :=
        whiskerLeftIso _ (Scheme.Modules.pullbackTensorObjIso σ _ _)
    _ ≅ (Scheme.Modules.pullback (σ ≫ addMor f L)).obj 𝓜 ⊗
          ((Scheme.Modules.pullback (σ ≫ pullback.fst f f)).obj D ⊗ (Scheme.Modules.pullback (σ ≫ pullback.snd f f)).obj D) :=
        ((Scheme.Modules.pullbackComp σ (addMor f L)).app 𝓜) ⊗ᵢ
          (((Scheme.Modules.pullbackComp σ (pullback.fst f f)).app D) ⊗ᵢ ((Scheme.Modules.pullbackComp σ (pullback.snd f f)).app D))
    _ ≅ (Scheme.Modules.pullback (addMor f L)).obj 𝓜 ⊗
          ((Scheme.Modules.pullback (pullback.snd f f)).obj D ⊗ (Scheme.Modules.pullback (pullback.fst f f)).obj D) :=
        ((Scheme.Modules.pullbackCongr (pullbackSymmetry_hom_comp_addMor L hc)).app 𝓜) ⊗ᵢ
          (((Scheme.Modules.pullbackCongr (pullbackSymmetry_hom_comp_fst f f)).app D) ⊗ᵢ
           ((Scheme.Modules.pullbackCongr (pullbackSymmetry_hom_comp_snd f f)).app D))
    _ ≅ mumfordBundle f L 𝓜 := whiskerLeftIso _ (β_ _ _)

end LBirigid

open LBirigid in
theorem solution
    (k : Type) [Field k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))
    (L : RelativeGroupLaw k f) (hc : L.IsCommutative) (𝓜 : A.Modules) :
    Nonempty ((Scheme.Modules.pullback (pullbackSymmetry f f).hom).obj (mumfordBundle f L 𝓜) ≅ mumfordBundle f L 𝓜) := nonempty_pullback_pullbackSymmetry_mumfordBundle_iso L hc 𝓜
