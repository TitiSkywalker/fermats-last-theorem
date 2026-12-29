module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_AutomorphicForm_AdelicKernel
public import Definitions.Def_AutomorphicForm_CanonicalTruncationDomain
public import Definitions.Def_AutomorphicForm_GeometricRemainder
public import Definitions.Def_AutomorphicForm_InducedSection
public import Definitions.Def_AutomorphicForm_EtaFamily
public import Definitions.Def_AutomorphicForm_WeylIntertwining
public import Definitions.Def_AutomorphicForm_SlabProfile
public import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
public import Definitions.Def_AutomorphicForm_ArchKFinite
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_localChar_eq_one_of_isInducedSection_etaFst_etaSnd_of_ne_zero_of_principalLevel_of_valued_sub_one_le
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instCountableOfNumberField_definitions
attribute [-simp] AdelicDock.coe_finEmbed AdelicDock.splice_apply_self AdelicDock.coe_localEmbed

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open IsDedekindDomain
open scoped ComplexConjugate NNReal

attribute [local instance] NumberField.AdelicHaar.glBorel

open AutomorphicForm

theorem AutomorphicForm.localChar_eq_one_of_isInducedSection_etaFst_etaSnd_of_ne_zero_of_principalLevel_of_valued_sub_one_le
    (K : Type) [Field K] [NumberField K]
    (N : Ideal (𝓞 K)) :
    let αm : (AdeleRing (𝓞 K) K)ˣ →* ℝˣ :=
      ((NNReal.toRealHom : ℝ≥0 →+* ℝ).toMonoidHom.comp
        (distribHaarChar (AdeleRing (𝓞 K) K))).toHomUnits
    letI := adeleBorel (𝓞 K) K
    ∀ (hαm : ∀ x, 0 < ((αm x : ℝˣ) : ℝ))
      (μ ν : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (s : ℂ)
      (φ : AdelicGL2 (𝓞 K) K → ℂ)
      (_hφ : IsInducedSection (𝓞 K) K (etaFst μ αm hαm s) (etaSnd ν αm hαm s) φ)
      (_hφ0 : φ ≠ 0)
      (_hφlev : ∀ (g : AdelicGL2 (𝓞 K) K), ∀ u ∈ principalLevel (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K, φ (g * u) = φ g)
      (v : HeightOneSpectrum (𝓞 K)) (t : (v.adicCompletion K)ˣ)
      (_ht : (t : v.adicCompletion K) ∈ v.adicCompletionIntegers K)
      (_ht' : ((t⁻¹ : (v.adicCompletion K)ˣ) : v.adicCompletion K) ∈ v.adicCompletionIntegers K)
      (_htN : Valued.v ((t : v.adicCompletion K) - 1) ≤ idealBound (𝓞 K) N v),
    NumberField.TateGlobal.localChar μ v t = 1 ∧ NumberField.TateGlobal.localChar ν v t = 1 := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_localChar_eq_one_of_isInducedSection_etaFst_etaSnd_of_ne_zero_of_principalLevel_of_valued_sub_one_le.solution
