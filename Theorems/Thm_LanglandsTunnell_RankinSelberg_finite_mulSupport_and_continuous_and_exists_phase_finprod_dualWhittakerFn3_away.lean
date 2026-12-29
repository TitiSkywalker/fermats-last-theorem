module
public import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
public import Definitions.Def_AutomorphicForm_FormalBaseChange
public import Definitions.Def_AutomorphicForm_IsotypicCuspSpace
public import Definitions.Def_AutomorphicForm_ArchWeightCharTransport
public import Definitions.Def_AutomorphicForm_FactorizableTestFn
public import Definitions.Def_AutomorphicForm_WhittakerCoefficient
public import Definitions.Def_NumberField_StandardGlobalAddCharRat
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
public import Definitions.Def_LanglandsTunnell_ArchBaseChange
public import Definitions.Def_LanglandsTunnell_RSGlobalIntegral
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_LanglandsTunnell_HeckeTate
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_RatIdele_Normalizer
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_LanglandsTunnell_RSCarrierSplit
public import Definitions.Def_AutomorphicForm_UnipotentQuotient
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_AutomorphicForm_WhittakerModelLocal
public import Definitions.Def_LanglandsTunnell_CubicInduction_CellBumps
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_LanglandsTunnell_LambdaSquared
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_RankinSelberg_finite_mulSupport_and_continuous_and_exists_phase_finprod_dualWhittakerFn3_away
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell LanglandsTunnell.Converse
open NumberField.TateGlobal NumberField.AdelicLevel NumberField.AdelicBox NumberField.InfinitePlace.Completion
open LanglandsTunnell.RankinSelberg LanglandsTunnell.CubicInduction MeasureTheory
open scoped nonZeroDivisors ENNReal
attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel

open LanglandsTunnell.TateLocal UnramifiedWhittaker in
open scoped Classical in

theorem LanglandsTunnell.RankinSelberg.finite_mulSupport_and_continuous_and_exists_phase_finprod_dualWhittakerFn3_away
    (K : Type) [Field K] [NumberField K]
    [Algebra (𝓞 ℚ) (𝓞 K)] [Algebra.IsIntegral (𝓞 ℚ) (𝓞 K)]
    (pins : CarrierPins ℚ) (ψ : AddChar (AdeleRing (𝓞 ℚ) ℚ) ℂ) (hψQ : ψ⁻¹ = NumberField.StandardAddChar.psiQ)
    (μ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (F : CubicInductionForm K pins ψ μ)
    (hF1 : ∀ v, ¬ IsRamifiedIn K v → LanglandsTunnell.TateLocal.addCharLevel (psiLoc ψ v) = 0 → F.whittakerLoc v 1 = 1)
    (hlev : ∀ v : HeightOneSpectrum (𝓞 ℚ), LanglandsTunnell.TateLocal.addCharLevel (psiLoc ψ v) = 0)
    (hBad : ∀ T : Finset (HeightOneSpectrum (𝓞 ℚ)),
      (∀ v ∈ T, IsBadPlace K μ v → ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
        ∀ k ∈ Uv, ∀ g : LocalGL3 v, F.whittakerLoc v (g * k) = F.whittakerLoc v g) ∧
      (∀ v ∈ T, IsBadPlace K μ v → ∀ W ∈ gl3CyclicSubspace (F.whittakerLoc v), W ≠ 0 →
        F.whittakerLoc v ∈ gl3CyclicSubspace W))
    (S' : Finset (HeightOneSpectrum (𝓞 ℚ))) (hgood : ∀ p : HeightOneSpectrum (𝓞 ℚ), p ∉ S' → ¬ IsBadPlace K μ p)
    (SQ : Finset (HeightOneSpectrum (𝓞 ℚ))) :
    (∀ v : HeightOneSpectrum (𝓞 ℚ), IsLocallyConstant (F.whittakerLoc v)) ∧
    (∀ Y : AdelicGL2 (𝓞 ℚ) ℚ, (Function.mulSupport fun v : HeightOneSpectrum (𝓞 ℚ) =>
      if v ∈ SQ then (1 : ℂ) else dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v Y))).Finite) ∧
    (Continuous fun g : finiteAdelicGL2Subgroup ℚ => ∏ᶠ v : HeightOneSpectrum (𝓞 ℚ),
      if v ∈ SQ then (1 : ℂ) else dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v (g : AdelicGL2 (𝓞 ℚ) ℚ)))) ∧
    (∀ (t : AdeleRing (𝓞 ℚ) ℚ) (Y : AdelicGL2 (𝓞 ℚ) ℚ), ∃ θ : ℂ, ‖θ‖ = 1 ∧
      (∏ᶠ v : HeightOneSpectrum (𝓞 ℚ), if v ∈ SQ then (1 : ℂ) else
          dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v (unipotentGL2 t * Y)))) =
        θ * ∏ᶠ v : HeightOneSpectrum (𝓞 ℚ), if v ∈ SQ then (1 : ℂ) else
          dualWhittakerFn3 (F.whittakerLoc v) (iotaGL (localAt ℚ v Y))) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_RankinSelberg_finite_mulSupport_and_continuous_and_exists_phase_finprod_dualWhittakerFn3_away.solution
