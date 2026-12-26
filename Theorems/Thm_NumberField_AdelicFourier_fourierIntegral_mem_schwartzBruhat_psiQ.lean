module
public import Definitions.Def_NumberField_AdelicFourier
public import Definitions.Def_NumberField_StandardGlobalAddCharRat
public import P2M.Util
public import P2M.Sol.S_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_psiQ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField NumberField.AdelicFourier
theorem NumberField.AdelicFourier.fourierIntegral_mem_schwartzBruhat_psiQ [MeasurableSpace (AdeleRing (𝓞 ℚ) ℚ)] [BorelSpace (AdeleRing (𝓞 ℚ) ℚ)]
    (μ : MeasureTheory.Measure (AdeleRing (𝓞 ℚ) ℚ)) [μ.IsAddHaarMeasure] {f : AdeleRing (𝓞 ℚ) ℚ → ℂ} (hf : f ∈ schwartzBruhat ℚ) :
    fourierIntegral NumberField.StandardAddChar.psiQ μ f ∈ schwartzBruhat ℚ := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicFourier_fourierIntegral_mem_schwartzBruhat_psiQ.solution
