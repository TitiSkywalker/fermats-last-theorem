module
public import Theorems.Thm_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat
public import Definitions.Def_NumberField_StandardGlobalAddCharRat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_psiQ

set_option Elab.async false
set_option Elab.async true

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_psiQ.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_psiQ.NumberField.AdelicFourier"

namespace NumberField p2m_export "NumberField" "AdeleRing AdelicFourier.fourierIntegral_mem_schwartzBruhat StandardAddChar.psiQ StandardAddChar.isGlobalAddChar_psiQ" namespace AdelicFourier p2m_export "NumberField.AdelicFourier" "fourierIntegral_mem_schwartzBruhat fourierIntegral schwartzBruhat" end NumberField.AdelicFourier
p2m_open_scoped "NumberField NumberField.AdelicFourier" in
theorem NumberField.AdelicFourier.fourierIntegral_mem_schwartzBruhat_psiQ_impl
    [MeasurableSpace (AdeleRing (𝓞 ℚ) ℚ)] [BorelSpace (AdeleRing (𝓞 ℚ) ℚ)]
    (μ : MeasureTheory.Measure (AdeleRing (𝓞 ℚ) ℚ)) [μ.IsAddHaarMeasure] {f : AdeleRing (𝓞 ℚ) ℚ → ℂ} (hf : f ∈ schwartzBruhat ℚ) :
    fourierIntegral NumberField.StandardAddChar.psiQ μ f ∈ schwartzBruhat ℚ :=
  NumberField.AdelicFourier.fourierIntegral_mem_schwartzBruhat ℚ μ NumberField.StandardAddChar.isGlobalAddChar_psiQ hf

p2m_open "NumberField P2MW.S_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_psiQ.NumberField NumberField.AdelicFourier P2MW.S_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_psiQ.NumberField.AdelicFourier"

theorem solution [MeasurableSpace (AdeleRing (𝓞 ℚ) ℚ)] [BorelSpace (AdeleRing (𝓞 ℚ) ℚ)]
    (μ : MeasureTheory.Measure (AdeleRing (𝓞 ℚ) ℚ)) [μ.IsAddHaarMeasure] {f : AdeleRing (𝓞 ℚ) ℚ → ℂ} (hf : f ∈ schwartzBruhat ℚ) :
    fourierIntegral NumberField.StandardAddChar.psiQ μ f ∈ schwartzBruhat ℚ := by
  first
    | exact NumberField.AdelicFourier.fourierIntegral_mem_schwartzBruhat_psiQ_impl μ hf
    | (apply NumberField.AdelicFourier.fourierIntegral_mem_schwartzBruhat_psiQ_impl <;> assumption)
