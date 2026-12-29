module
public import Definitions.Def_AutomorphicForm_RowIsometryInvariance
public import Definitions.Def_AutomorphicForm_AutomorphicFnAt
public import Definitions.Def_AutomorphicForm_SlabProfile
public import Definitions.Def_AutomorphicForm_ResidualSpan
public import Definitions.Def_AutomorphicForm_InducedSection
public import Definitions.Def_AutomorphicForm_EtaFamily
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import Definitions.Def_AutomorphicForm_ArchKFinite
public import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import Definitions.Def_NumberField_AdelicBox
public import Definitions.Def_NumberField_IdeleProductMeasure
public import Definitions.Def_AutomorphicForm_RationalTorusUnipotentQuotient
public import Mathlib.Analysis.Meromorphic.NormalForm
public import P2M.Util
public import P2M.Sol.S_NumberField_Idele_lintegral_comp_mul_norm_one_mul_maximalCompact_eq_of_isFundamentalDomain_of_periodic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions instCountableOfNumberField_definitions

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm
open scoped NNReal ENNReal Topology

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel
  NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel
  NumberField.Idele.ideleBorel NumberField.Idele.borelSpace_ideleBorel

noncomputable section

theorem NumberField.Idele.lintegral_comp_mul_norm_one_mul_maximalCompact_eq_of_isFundamentalDomain_of_periodic
    (F : Type) [Field F] [NumberField F]
    (D : Set (AdeleRing (𝓞 F) F)ˣ) (_hDm : MeasurableSet D)
    (_hDF : IsFundamentalDomain (M4aHerbrand.principalIdeles (𝓞 F) F) D (NumberField.Idele.idelicHaar F))
    (f : (AdeleRing (𝓞 F) F)ˣ × ↥(adelicMaximalCompact F) → ℝ≥0∞) (_hf : Measurable f)
    (_hper : ∀ γ : (AdeleRing (𝓞 F) F)ˣ, γ ∈ M4aHerbrand.principalIdeles (𝓞 F) F →
      ∀ (t : (AdeleRing (𝓞 F) F)ˣ) (k : ↥(adelicMaximalCompact F)), f (γ * t, k) = f (t, k))
    (c : (AdeleRing (𝓞 F) F)ˣ) (_hc : NumberField.TateGlobal.ideleNorm F c = 1)
    (b : ↥(adelicMaximalCompact F)) :
    ∫⁻ p, f (p.1 * c, b * p.2)
        ∂((((NumberField.Idele.idelicHaar F).restrict D).withDensity
            (fun t : (AdeleRing (𝓞 F) F)ˣ => ENNReal.ofReal ((NumberField.TateGlobal.ideleNorm F t)⁻¹))).prod
          (maximalCompactHaar F)) =
      ∫⁻ p, f p
        ∂((((NumberField.Idele.idelicHaar F).restrict D).withDensity
            (fun t : (AdeleRing (𝓞 F) F)ˣ => ENNReal.ofReal ((NumberField.TateGlobal.ideleNorm F t)⁻¹))).prod
          (maximalCompactHaar F)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_Idele_lintegral_comp_mul_norm_one_mul_maximalCompact_eq_of_isFundamentalDomain_of_periodic.solution

end
