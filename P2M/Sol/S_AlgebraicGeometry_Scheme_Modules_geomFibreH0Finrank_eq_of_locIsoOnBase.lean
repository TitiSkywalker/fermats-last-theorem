module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_PolarisationRosati
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_pullback_of_comp_eq
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_equivalence
public import Theorems.Thm_AlgebraicGeometry_Polarisation_LocIsoOnBase_tensor
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsInvertible_pullback_dual_monoidalV2
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_geomFibreH0Finrank_eq_of_isPullback
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_geomFibreH0Finrank_eq_of_locIsoOnBase
attribute [-instance] PresheafOfModules.PullbackMonoidal.pullback_monoidal PresheafOfModules.PullbackMonoidal.isIso_δ PresheafOfModules.pushforward_laxMonoidal PresheafOfModules.PullbackMonoidal.isIso_η PresheafOfModules.free_monoidal PresheafOfModules.restrictScalars_laxMonoidal PresheafOfModules.PullbackMonoidal.isIso_δ_gS PresheafOfModules.pullback_oplaxMonoidal PresheafOfModules.PullbackMonoidal.instPreservesColimitsOfSizeCompOppositeCommRingCatRingCatForget₂RingHomCarrierCarrierPb PresheafOfModules.pullback_monoidal' AlgebraicGeometry.Scheme.Modules.preservesBinaryProducts_opensMap AlgebraicGeometry.Scheme.Modules.pullback_monoidal AlgebraicGeometry.Scheme.Modules.sheafify_isLocalization' AlgebraicGeometry.Scheme.Modules.preservesTerminal_opensMap AlgebraicGeometry.Scheme.Modules.pullback₀_monoidal AlgebraicGeometry.Scheme.Modules.preservesFiniteProducts_opensMap AlgebraicGeometry.Scheme.Modules.instLiftingPresheafOfModulesSheafifyPresheafWOpensCarrierCarrierCommRingCatGrothendieckTopologyObjFunctorOppositeIsSheafSheafCompPullback₀Pullback
attribute [-simp] PresheafOfModules.freeεIso_hom_app PresheafOfModules.freeμIso_hom_app

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits CategoryTheory.MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.Polarisation"

universe u v

namespace R2LocIso

variable {S : Type u} [CommRing S]

theorem geomFibreH0Finrank_eq_of_locIsoOnBase {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S)) {𝓛 𝓛' : A.Modules}
    (h : LocIsoOnBase f 𝓛 𝓛') (k : Type u) [Field k] (sk : S →+* k) :
    Scheme.Modules.geomFibreH0Finrank f 𝓛 k sk = Scheme.Modules.geomFibreH0Finrank f 𝓛' k sk := by
  classical

  let s : ↥(Spec (CommRingCat.of S)) := (⟨RingHom.ker sk, RingHom.ker_isPrime sk⟩ : PrimeSpectrum S)
  obtain ⟨U, hsU, ⟨e⟩⟩ := h s

  obtain ⟨V, ⟨r, rfl⟩, hsV, hVU⟩ := (TopologicalSpace.Opens.isBasis_iff_nbhd.1
    (PrimeSpectrum.isBasis_basic_opens (R := S))) hsU
  have hr : sk r ≠ 0 := by
    have : r ∉ RingHom.ker sk := (PrimeSpectrum.mem_basicOpen r s).1 hsV
    rwa [RingHom.mem_ker] at this

  let S' : Type u := Localization.Away r
  let φ : S →+* S' := algebraMap S S'
  let ψ : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of S) := Spec.map (CommRingCat.ofHom φ)
  let c := pullback.fst f ψ
  let f' := pullback.snd f ψ
  have hc : IsPullback c f' f ψ := IsPullback.of_hasPullback f ψ

  have hunit : IsUnit (sk r) := isUnit_iff_ne_zero.2 hr
  let sK : S' →+* k := IsLocalization.Away.lift r hunit
  have hsK : sK.comp φ = sk := IsLocalization.Away.lift_comp r hunit

  have hrange : Set.range (c : ↥(pullback f ψ) → ↥A) ⊆ Set.range ((f ⁻¹ᵁ U).ι : ↥(f ⁻¹ᵁ U) → ↥A) := by
    rw [Scheme.Opens.range_ι]
    rintro _ ⟨a, rfl⟩
    show f.base (c.base a) ∈ U
    have h1 : f.base (c.base a) = ψ.base (f'.base a) := by
      exact congrArg (fun g => g.base a) (pullback.condition (f := f) (g := ψ))
    rw [h1]
    apply hVU
    rw [show ψ.base (f'.base a) = PrimeSpectrum.comap φ (f'.base a) by simp [Spec.map_base]; rfl]
    rw [PrimeSpectrum.mem_basicOpen, PrimeSpectrum.comap_asIdeal, Ideal.mem_comap]
    intro hmem
    exact (f'.base a).2.ne_top (Ideal.eq_top_of_isUnit_mem _ hmem
      (IsLocalization.Away.algebraMap_isUnit r))
  let c' := IsOpenImmersion.lift (f ⁻¹ᵁ U).ι c hrange
  have hc' : c' ≫ (f ⁻¹ᵁ U).ι = c := IsOpenImmersion.lift_fac _ _ _

  have ec : (Scheme.Modules.pullback c).obj 𝓛 ≅ (Scheme.Modules.pullback c).obj 𝓛' :=
    (Scheme.Modules.pullbackCongr hc'.symm).app 𝓛 ≪≫ ((Scheme.Modules.pullbackComp c' (f ⁻¹ᵁ U).ι).app 𝓛).symm ≪≫
      (Scheme.Modules.pullback c').mapIso e ≪≫ (Scheme.Modules.pullbackComp c' (f ⁻¹ᵁ U).ι).app 𝓛' ≪≫
      (Scheme.Modules.pullbackCongr hc').app 𝓛'
  have h1 := AlgebraicGeometry.Scheme.Modules.geomFibreH0Finrank_eq_of_isPullback φ f f' c hc 𝓛
    ((Scheme.Modules.pullback c).obj 𝓛') ec k sK
  have h2 := AlgebraicGeometry.Scheme.Modules.geomFibreH0Finrank_eq_of_isPullback φ f f' c hc 𝓛'
    ((Scheme.Modules.pullback c).obj 𝓛') (Iso.refl _) k sK
  rw [hsK] at h1 h2
  rw [← h1, h2]

end R2LocIso

open R2LocIso in
theorem solution
    {S : Type u} [CommRing S] {A : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of S)) {M M' : A.Modules}
    (h : LocIsoOnBase f M M') (k : Type u) [Field k] (sk : S →+* k) :
    Scheme.Modules.geomFibreH0Finrank f M k sk = Scheme.Modules.geomFibreH0Finrank f M' k sk :=
  geomFibreH0Finrank_eq_of_locIsoOnBase f h k sk
