module
public import Definitions.Def_LanglandsTunnell_CubicInduction_CellBumps
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Definitions.Def_LanglandsTunnell_LambdaSquared
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_RatIdele_Normalizer

public import Definitions.Def_LanglandsTunnell_CubicInduction_GodementSection
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_TateLocal_exists_gamma_forall_twoVarZeta_rational_and_clearedFE
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instCountableOfNumberField_definitions

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory
  LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker
  LanglandsTunnell.Converse LanglandsTunnell.CubicInduction
open scoped nonZeroDivisors
open NumberField.AdelicLevel (diagOne)

open scoped Classical

theorem LanglandsTunnell.TateLocal.exists_gamma_forall_twoVarZeta_rational_and_clearedFE
    (p : HeightOneSpectrum (𝓞 ℚ))
    (μ ν : (p.adicCompletion ℚ)ˣ →* ℂˣ) (hμ : IsLocallyConstant μ) (hν : IsLocallyConstant ν) :
    letI := localBorel ℚ p
    ∃ (Γn Γd : Polynomial ℂ) (eΓ : ℤ), Γn ≠ 0 ∧ Γd ≠ 0 ∧
      ∀ (φ : p.adicCompletion ℚ × p.adicCompletion ℚ → ℂ), IsLocallyConstant φ → HasCompactSupport φ →
        ∃ (P Pd Q Qd : Polynomial ℂ) (m md : ℤ) (σ σd : ℝ), Q ≠ 0 ∧ Qd ≠ 0 ∧

          (∀ s : ℂ, σ < s.re →
            Integrable (fun ad : (p.adicCompletion ℚ)ˣ × (p.adicCompletion ℚ)ˣ =>
              φ ((ad.1 : p.adicCompletion ℚ), (ad.2 : p.adicCompletion ℚ)) * ((μ ad.1 : ℂˣ) : ℂ) * ((ν ad.2 : ℂˣ) : ℂ) *
                ((modulus (ad.1 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ s * ((modulus (ad.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ s)
              ((Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))).prod
                (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) ∧
            (∫ ad : (p.adicCompletion ℚ)ˣ × (p.adicCompletion ℚ)ˣ,
                φ ((ad.1 : p.adicCompletion ℚ), (ad.2 : p.adicCompletion ℚ)) * ((μ ad.1 : ℂˣ) : ℂ) * ((ν ad.2 : ℂˣ) : ℂ) *
                  ((modulus (ad.1 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ s * ((modulus (ad.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ s
                ∂((Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))).prod
                  (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))))) * Q.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) =
              (Ideal.absNorm p.asIdeal : ℂ) ^ ((m : ℂ) * s) * P.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) ∧

          (∀ s : ℂ, σd < s.re →
            Integrable (fun ad : (p.adicCompletion ℚ)ˣ × (p.adicCompletion ℚ)ˣ =>
              (∫ uv : p.adicCompletion ℚ × p.adicCompletion ℚ,
                  φ uv * NumberField.StandardAddChar.psiLocal ℚ p (uv.1 * (ad.1 : p.adicCompletion ℚ) + uv.2 * (ad.2 : p.adicCompletion ℚ))
                  ∂((selfDualHaarAt ℚ p).prod (selfDualHaarAt ℚ p))) *
                ((μ⁻¹ ad.1 : ℂˣ) : ℂ) * ((ν⁻¹ ad.2 : ℂˣ) : ℂ) *
                ((modulus (ad.1 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 + s) * ((modulus (ad.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 + s))
              ((Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))).prod
                (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) ∧
            (∫ ad : (p.adicCompletion ℚ)ˣ × (p.adicCompletion ℚ)ˣ,
                (∫ uv : p.adicCompletion ℚ × p.adicCompletion ℚ,
                    φ uv * NumberField.StandardAddChar.psiLocal ℚ p (uv.1 * (ad.1 : p.adicCompletion ℚ) + uv.2 * (ad.2 : p.adicCompletion ℚ))
                    ∂((selfDualHaarAt ℚ p).prod (selfDualHaarAt ℚ p))) *
                  ((μ⁻¹ ad.1 : ℂˣ) : ℂ) * ((ν⁻¹ ad.2 : ℂˣ) : ℂ) *
                  ((modulus (ad.1 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 + s) * ((modulus (ad.2 : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 + s)
                ∂((Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))).prod
                  (Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))))) * Qd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) =
              (Ideal.absNorm p.asIdeal : ℂ) ^ ((md : ℂ) * s) * Pd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) ∧

          (∀ s : ℂ,
            (Ideal.absNorm p.asIdeal : ℂ) ^ ((md : ℂ) * s) * Pd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) *
                Q.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ s) * Γd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) =
              Γn.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) * (Ideal.absNorm p.asIdeal : ℂ) ^ ((eΓ : ℂ) * s) *
                ((Ideal.absNorm p.asIdeal : ℂ) ^ ((m : ℂ) * (-s)) * P.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ s)) *
                Qd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s))) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_twoVarZeta_rational_and_clearedFE.solution
