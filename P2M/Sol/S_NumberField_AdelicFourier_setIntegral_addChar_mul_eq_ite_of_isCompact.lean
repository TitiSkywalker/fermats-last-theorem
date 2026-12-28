module

public import Mathlib
public import Definitions.Def_NumberField_AdelicFourier
public import Definitions.Def_NumberField_AdelicBox
public import Definitions.Def_AutomorphicForm_WhittakerCoefficient
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact

set_option autoImplicit false
set_option maxHeartbeats 1600000

noncomputable section

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact.NumberField.AdelicFourier NumberField.AdelicBox AutomorphicForm IsDedekindDomain MeasureTheory"

open scoped Classical FourierTransform nonZeroDivisors

namespace NumberField
namespace AdelicFourier
namespace Ws25OrthK
p2m_open "NumberField.AdelicFourier NumberField"

variable {F : Type} [Field F] [NumberField F]
  [MeasurableSpace (FiniteAdeleRing (𝓞 F) F)] [BorelSpace (FiniteAdeleRing (𝓞 F) F)]
  (ν : Measure (FiniteAdeleRing (𝓞 F) F)) [ν.IsAddHaarMeasure]
  (ψf : AddChar (FiniteAdeleRing (𝓞 F) F) ℂ)
  (K : AddSubgroup (FiniteAdeleRing (𝓞 F) F))

omit [BorelSpace (FiniteAdeleRing (𝓞 F) F)] in

theorem setIntegral_comp_add_left_eq [MeasurableAdd (FiniteAdeleRing (𝓞 F) F)]
    (g : FiniteAdeleRing (𝓞 F) F → ℂ)
    {c : FiniteAdeleRing (𝓞 F) F} (hc : c ∈ K) :
    ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), g (c + z) ∂ν
      = ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), g z ∂ν := by
  have hpre : (fun z : FiniteAdeleRing (𝓞 F) F => c + z) ⁻¹' (K : Set (FiniteAdeleRing (𝓞 F) F))
      = (K : Set (FiniteAdeleRing (𝓞 F) F)) := by
    ext z
    simp only [Set.mem_preimage]
    exact ⟨fun h => by simpa using K.add_mem (K.neg_mem hc) h, fun h => K.add_mem hc h⟩
  have h := (measurePreserving_add_left ν c).setIntegral_preimage_emb
    (measurableEmbedding_addLeft c) g (K : Set (FiniteAdeleRing (𝓞 F) F))
  rwa [hpre] at h

theorem char_mul_setIntegral_eq (hKm : MeasurableSet (K : Set (FiniteAdeleRing (𝓞 F) F)))
    (ξ : FiniteAdeleRing (𝓞 F) F) {c : FiniteAdeleRing (𝓞 F) F} (hc : c ∈ K) :
    ψf (ξ * c) * ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν
      = ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν := by
  calc ψf (ξ * c) * ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν
      = ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * c) * ψf (ξ * z) ∂ν :=
        (integral_const_mul _ _).symm
    _ = ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * (c + z)) ∂ν := by
        refine setIntegral_congr_fun hKm (fun z _ => ?_)
        rw [mul_add, AddChar.map_add_eq_mul]
    _ = ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν :=
        setIntegral_comp_add_left_eq ν K (fun z => ψf (ξ * z)) hc

theorem setIntegral_addChar_mul_eq_ite (hK : IsCompact (K : Set (FiniteAdeleRing (𝓞 F) F)))
    (ξ : FiniteAdeleRing (𝓞 F) F) :
    ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν
      = if (∀ z ∈ K, ψf (ξ * z) = 1) then ((ν K).toReal : ℂ) else 0 := by
  have hKm : MeasurableSet (K : Set (FiniteAdeleRing (𝓞 F) F)) := hK.isClosed.measurableSet
  split_ifs with h
  · rw [setIntegral_congr_fun hKm (fun z hz => h z hz), setIntegral_const]
    simp [Measure.real]
  · have h' : ∃ c ∈ K, ψf (ξ * c) ≠ 1 := by
      by_contra h'
      exact h (fun z hz => by_contra fun hz' => h' ⟨z, hz, hz'⟩)
    obtain ⟨c, hcK, hc⟩ := h'
    have hkey := char_mul_setIntegral_eq ν ψf K hKm ξ hcK
    by_contra hI
    apply hc
    have h1 : ψf (ξ * c) * ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν
        = 1 * ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν := by
      rw [hkey, one_mul]
    exact mul_right_cancel₀ hI h1

end NumberField.AdelicFourier.Ws25OrthK

end

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact.NumberField.AdelicFourier NumberField.AdelicBox AutomorphicForm IsDedekindDomain MeasureTheory"
open scoped Classical FourierTransform nonZeroDivisors

theorem solution
    (F : Type) [Field F] [NumberField F]
    [MeasurableSpace (FiniteAdeleRing (𝓞 F) F)] [BorelSpace (FiniteAdeleRing (𝓞 F) F)]
    (ν : MeasureTheory.Measure (FiniteAdeleRing (𝓞 F) F)) [ν.IsAddHaarMeasure]
    (ψf : AddChar (FiniteAdeleRing (𝓞 F) F) ℂ)
    (K : AddSubgroup (FiniteAdeleRing (𝓞 F) F)) (hK : IsCompact (K : Set (FiniteAdeleRing (𝓞 F) F)))
    (ξ : FiniteAdeleRing (𝓞 F) F) :
    ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν
      = if (∀ z ∈ K, ψf (ξ * z) = 1) then ((ν K).toReal : ℂ) else 0 :=
  NumberField.AdelicFourier.Ws25OrthK.setIntegral_addChar_mul_eq_ite ν ψf K hK ξ

end S_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact
end P2MW
end

-- merged from Theorems/Thm_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField NumberField.AdelicFourier NumberField.AdelicBox AutomorphicForm IsDedekindDomain MeasureTheory
open scoped Classical FourierTransform nonZeroDivisors
theorem NumberField.AdelicFourier.setIntegral_addChar_mul_eq_ite_of_isCompact
    (F : Type) [Field F] [NumberField F]
    [MeasurableSpace (FiniteAdeleRing (𝓞 F) F)] [BorelSpace (FiniteAdeleRing (𝓞 F) F)]
    (ν : MeasureTheory.Measure (FiniteAdeleRing (𝓞 F) F)) [ν.IsAddHaarMeasure]
    (ψf : AddChar (FiniteAdeleRing (𝓞 F) F) ℂ)
    (K : AddSubgroup (FiniteAdeleRing (𝓞 F) F)) (hK : IsCompact (K : Set (FiniteAdeleRing (𝓞 F) F)))
    (ξ : FiniteAdeleRing (𝓞 F) F) :
    ∫ z in (K : Set (FiniteAdeleRing (𝓞 F) F)), ψf (ξ * z) ∂ν
      = if (∀ z ∈ K, ψf (ξ * z) = 1) then ((ν K).toReal : ℂ) else 0 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicFourier_setIntegral_addChar_mul_eq_ite_of_isCompact.solution

end
