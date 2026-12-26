module
public import Mathlib
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_NumberField_PlaceTransport
public import Definitions.Def_NumberField_InfinitePlaceTransport
public import Theorems.Thm_M4aHerbrand_subsingleton_ideleGaloisDescent
public import Theorems.Thm_M4aHerbrand_GenuineDescent_genuineDescentDatum_act_snd_apply
public import Theorems.Thm_M4aHerbrand_GenuineDescent_genuineDescentDatum_act_fst_apply
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_M4aHerbrand_IdeleGaloisDescent_stabilizesUnitIdeles_placesOverPrimes

set_option autoImplicit false
open NumberField IsDedekindDomain M4aHerbrand M4aHerbrand.GenuineDescent
open scoped NumberField.PlaceTransport

theorem solution
    (E F : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Algebra E F]
    (D : IdeleGaloisDescent (𝓞 F) E F) (S : Set Nat.Primes) :
    D.StabilizesUnitIdeles (NumberField.placesOverPrimes F S) := by
  classical

  haveI := M4aHerbrand.subsingleton_ideleGaloisDescent (𝓞 F) E F
  obtain rfl : D = genuineDescentDatum E F := Subsingleton.elim _ _
  set T : Set (HeightOneSpectrum (𝓞 F)) := NumberField.placesOverPrimes F S with hTdef

  have hTstab : ∀ (σ : F ≃ₐ[E] F) (w : HeightOneSpectrum (𝓞 F)), σ • w ∈ T ↔ w ∈ T := by
    intro σ w
    simp only [hTdef, NumberField.mem_placesOverPrimes_iff, NumberField.PlaceTransport.mem_smul_asIdeal_iff]
    refine exists_congr fun q => and_congr_right fun _ => ?_
    rw [show σ⁻¹ • ((q : ℕ) : 𝓞 F) = ((q : ℕ) : 𝓞 F) from map_natCast (MulSemiringAction.toRingHom _ (𝓞 F) σ⁻¹) q]
  intro g x hx
  obtain ⟨hU, hinf, hT⟩ := (mem_unitIdelesTrivialOn_iff T x).mp hx
  have hval : ∀ y : (AdeleRing (𝓞 F) F)ˣ,
      (((genuineDescentDatum E F).unitsAct g y : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)
        = (genuineDescentDatum E F).act g (y : AdeleRing (𝓞 F) F) := fun _ => rfl
  rw [mem_unitIdelesTrivialOn_iff]
  refine ⟨fun w hw => ?_, ?_, fun w hw => ?_⟩
  ·
    have h : g • (g⁻¹ • w) = w := smul_inv_smul g w
    have hw₀ : g⁻¹ • w ∉ T := fun h' => hw ((hTstab g⁻¹ w).mp h')
    obtain ⟨h1, h2⟩ := hU (g⁻¹ • w) hw₀
    refine ⟨?_, ?_⟩
    · rw [hval, M4aHerbrand.GenuineDescent.genuineDescentDatum_act_snd_apply E F g _ h,
        NumberField.PlaceTransport.transport_mem_adicCompletionIntegers_iff]
      exact h1
    · rw [← map_inv, hval, M4aHerbrand.GenuineDescent.genuineDescentDatum_act_snd_apply E F g _ h,
        NumberField.PlaceTransport.transport_mem_adicCompletionIntegers_iff]
      exact h2
  ·
    apply Units.ext
    funext w
    have h : g • (g⁻¹ • w) = w := smul_inv_smul g w
    rw [coe_infPart_apply, hval, M4aHerbrand.GenuineDescent.genuineDescentDatum_act_fst_apply E F g _ h]
    have hx1 : (x : AdeleRing (𝓞 F) F).1 = 1 := by rw [← coe_infPart_apply, hinf, Units.val_one]
    rw [hx1]
    show NumberField.InfinitePlaceTransport.transport g h ((1 : InfiniteAdeleRing F) (g⁻¹ • w)) = (1 : InfiniteAdeleRing F) w
    exact map_one _
  ·
    apply Units.ext
    have h : g • (g⁻¹ • w) = w := smul_inv_smul g w
    have hw₀ : g⁻¹ • w ∈ T := (hTstab g⁻¹ w).mpr hw |> fun h' => h'
    rw [coe_finPart_apply, hval, M4aHerbrand.GenuineDescent.genuineDescentDatum_act_snd_apply E F g _ h]
    have hx2 : (x : AdeleRing (𝓞 F) F).2 (g⁻¹ • w) = 1 := by rw [← coe_finPart_apply, hT _ hw₀, Units.val_one]
    rw [hx2, map_one, Units.val_one]
