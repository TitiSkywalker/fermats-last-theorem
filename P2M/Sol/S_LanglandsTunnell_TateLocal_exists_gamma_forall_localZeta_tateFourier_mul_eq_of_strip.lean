import Mathlib
import Definitions.Def_LanglandsTunnell_CubicInduction_CellBumps
import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
import Definitions.Def_LanglandsTunnell_RSCarrier
import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
import Definitions.Def_LanglandsTunnell_CubicLambda
import Definitions.Def_M4aHerbrand_GenuineDescent
import Definitions.Def_DedekindDomain_Completion_BaseChange
import Definitions.Def_AutomorphicForm_SmoothingKernel
import Definitions.Def_LanglandsTunnell_LambdaSquared
import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
import Definitions.Def_M4aHerbrand_SIdeleClassGroup
import Definitions.Def_RatIdele_Normalizer
import Definitions.Def_LanglandsTunnell_CubicInduction_Structure
import Definitions.Def_LanglandsTunnell_CubicInduction_GlobalZeta31
import Definitions.Def_AdelicDock_LocalEmbedding
import Definitions.Def_NumberField_StandardGlobalAddCharRat
import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
import Definitions.Def_NumberField_AdelicLevel
import Definitions.Def_LanglandsTunnell_CubicInduction_Congruence
import Definitions.Def_LanglandsTunnell_CubicInduction_GodementSection
import Theorems.Thm_LanglandsTunnell_CubicInduction_localZeta_tateFourier_mul_localLFactorAt_eq
import Lean
import Theorems.Thm_LanglandsTunnell_TateLocal_stdRootNumberAt_eq_one_of_hasConductorExponentAt_zero
import Theorems.Thm_LanglandsTunnell_TateLocal_stdRootNumberAt_ne_zero_of_hasConductorExponentAt
import Theorems.Thm_LanglandsTunnell_TateLocal_addCharLevel_psiLocal_rat
import Theorems.Thm_LanglandsTunnell_TateLocal_psiLocal_ne_one
import Theorems.Thm_LanglandsTunnell_TateLocal_isHaarMeasure_comap_val_mulMeasure
import Theorems.Thm_LanglandsTunnell_TateLocal_modulus_adicCompletion_eq_nnnorm
import P2M.Util
namespace P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse LanglandsTunnell.CubicInduction

open scoped nonZeroDivisors
open NumberField.AdelicLevel (diagOne)
open scoped Classical

noncomputable section

open MeasureTheory IsDedekindDomain NumberField NumberField.AdelicLevel LanglandsTunnell.TateLocal Topology
open scoped NNReal ENNReal

namespace ALLTWIST
namespace TSE

theorem borelSpace_units {G₀ : Type*} [GroupWithZero G₀] [TopologicalSpace G₀] [ContinuousInv₀ G₀]
    [MeasurableSpace G₀] [BorelSpace G₀] : BorelSpace G₀ˣ := by
  refine ⟨?_⟩
  have hind : (inferInstance : TopologicalSpace G₀ˣ) = TopologicalSpace.induced Units.val inferInstance :=
    (Units.isEmbedding_val₀ (G₀ := G₀)).eq_induced
  show MeasurableSpace.comap Units.val (inferInstance : MeasurableSpace G₀) = borel G₀ˣ
  rw [BorelSpace.measurable_eq (α := G₀), ← borel_comap, ← hind]

section Kv

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem valued_uniformizerUnit_zpow (m : ℤ) :
    Valued.v ((uniformizerUnit K v ^ m : (v.adicCompletion K)ˣ) : (v.adicCompletion K)) = WithZero.exp (-m) := by
  rw [Units.val_zpow_eq_zpow_val, map_zpow₀, valued_uniformizerUnit, ← WithZero.exp_zsmul]
  congr 1
  simp

theorem norm_eq_zpow_of_valued {x : (v.adicCompletion K)} {m : ℤ} (hx : Valued.v x = WithZero.exp m) :
    ‖x‖ = (Ideal.absNorm v.asIdeal : ℝ) ^ m := by
  rw [NumberField.FinitePlace.norm_def, hx,
    show (WithZero.exp m) = ((Multiplicative.ofAdd m : Multiplicative ℤ) : WithZero (Multiplicative ℤ))
      from rfl,
    WithZeroMulInt.toNNReal_neg_apply _ WithZero.coe_ne_zero, WithZero.unzero_coe, toAdd_ofAdd,
    NNReal.coe_zpow, NNReal.coe_natCast]

theorem coe_modulus_of_valued {x : (v.adicCompletion K)} {m : ℤ} (hx : Valued.v x = WithZero.exp m) :
    (modulus x : ℝ) = (Ideal.absNorm v.asIdeal : ℝ) ^ m := by
  rw [modulus_adicCompletion_eq_nnnorm K v x, coe_nnnorm, norm_eq_zpow_of_valued v hx]

theorem one_lt_absNorm : (1 : ℝ) < (Ideal.absNorm v.asIdeal : ℝ) := by
  have h2 : 2 ≤ Ideal.absNorm v.asIdeal := by
    have hne1 : Ideal.absNorm v.asIdeal ≠ 1 := by
      rw [Ne, Ideal.absNorm_eq_one_iff]; exact v.isPrime.ne_top
    have hne0 : Ideal.absNorm v.asIdeal ≠ 0 := Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot
    omega
  exact_mod_cast h2

private theorem _root_.ALLTWIST.TSE.isOpen_ball (k : ℤ) : IsOpen {x : (v.adicCompletion K) | Valued.v x ≤ WithZero.exp k} := by
  have ht : ((uniformizerUnit K v ^ (-k) : (v.adicCompletion K)ˣ) : (v.adicCompletion K)) ≠ 0 := Units.ne_zero _
  have h := isOpen_setOf_valued_le v _ ht
  rw [valued_uniformizerUnit_zpow, neg_neg] at h
  exact h

p2m_export "ALLTWIST.TSE" "isOpen_ball"

variable [MeasurableSpace (v.adicCompletion K)] [BorelSpace (v.adicCompletion K)]

scoped instance borelSpace_unitsKv : BorelSpace (v.adicCompletion K)ˣ := borelSpace_units

scoped instance measurableMul_unitsKv : MeasurableMul (v.adicCompletion K)ˣ := by infer_instance

variable (μ : Measure (v.adicCompletion K)) [μ.IsAddHaarMeasure]

def mulHaar : Measure (v.adicCompletion K)ˣ := Measure.comap Units.val (mulMeasure μ)

scoped instance isHaarMeasure_mulHaar : (mulHaar v μ).IsHaarMeasure :=
  isHaarMeasure_comap_val_mulMeasure K v μ

end Kv

section Span

variable {G : Type*} [Group G]

variable [TopologicalSpace G] [IsTopologicalGroup G]

end Span

theorem isAddHaarMeasure_selfDualHaarAt (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    letI := localBorel K v
    (selfDualHaarAt K v).IsAddHaarMeasure := by
  letI := localBorel K v
  haveI : BorelSpace (v.adicCompletion K) := borelSpace_localBorel K v
  set c : ℝ≥0 := (Ideal.absNorm v.asIdeal : ℝ≥0) ^ (-(addCharLevel (NumberField.StandardAddChar.psiLocal K v) : ℝ) / 2)
    with hc
  have hc0 : c ≠ 0 := by
    rw [hc]
    exact (NNReal.rpow_pos
      (by exact_mod_cast Nat.pos_of_ne_zero (Ideal.absNorm_eq_zero_iff.not.mpr v.ne_bot))).ne'
  have hdef : selfDualHaarAt K v = (c : ℝ≥0∞) • Measure.addHaarMeasure (integersPositiveCompacts K v) := rfl
  rw [hdef]
  exact Measure.IsAddHaarMeasure.smul _ (by exact_mod_cast hc0) ENNReal.coe_ne_top

end ALLTWIST.TSE
p2m_reactivate "P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST.TSE"
p2m_reactivate "P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST"

end
p2m_reactivate "P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST.TSE"

noncomputable section
namespace Ws28T0

open Topology Filter

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)

attribute [local instance] LanglandsTunnell.TateLocal.localBorel
attribute [local instance] LanglandsTunnell.TateLocal.borelSpace_localBorel

theorem modulus_coe_pos (y : Fˣ) : 0 < (modulus (y : F) : ℝ) := by
  exact_mod_cast modulus_pos (Units.ne_zero y)

theorem modulus_coe_ne_zero (y : Fˣ) : ((modulus (y : F) : ℝ) : ℂ) ≠ 0 := by
  exact_mod_cast (modulus_coe_pos p y).ne'

theorem modulus_eq_norm (x : F) : (modulus x : ℝ) = ‖x‖ := by
  rw [LanglandsTunnell.TateLocal.modulus_adicCompletion_eq_nnnorm ℚ p, coe_nnnorm]

def modPow (t : ℝ) : Fˣ →* ℂˣ where
  toFun y := Units.mk0 (((modulus (y : F) : ℝ) : ℂ) ^ (t : ℂ))
    (by rw [Ne, Complex.cpow_eq_zero_iff, not_and_or]; exact Or.inl (modulus_coe_ne_zero p y))
  map_one' := by
    ext
    simp [modulus_one]
  map_mul' y y' := by
    ext
    simp only [Units.val_mul, Units.val_mk0, modulus_mul, NNReal.coe_mul, Complex.ofReal_mul]
    rw [Complex.mul_cpow_ofReal_nonneg (NNReal.coe_nonneg _) (NNReal.coe_nonneg _)]

theorem modPow_apply (t : ℝ) (y : Fˣ) :
    ((modPow p t y : ℂˣ) : ℂ) = ((modulus (y : F) : ℝ) : ℂ) ^ (t : ℂ) := rfl

theorem isLocallyConstant_modulus_coe : IsLocallyConstant fun y : Fˣ => (modulus (y : F) : ℝ) := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro y₀
  have h0 : 0 < ‖(y₀ : F)‖ := norm_pos_iff.mpr (Units.ne_zero y₀)
  have hopen : IsOpen (Metric.ball (y₀ : F) ‖(y₀ : F)‖) := Metric.isOpen_ball
  have hmem : (fun y : Fˣ => (y : F)) ⁻¹' Metric.ball (y₀ : F) ‖(y₀ : F)‖ ∈ 𝓝 y₀ := by
    refine (hopen.preimage Units.continuous_val).mem_nhds ?_
    show (y₀ : F) ∈ Metric.ball (y₀ : F) ‖(y₀ : F)‖
    exact Metric.mem_ball_self h0
  refine Filter.mem_of_superset hmem fun y hy => ?_
  have hy' : ‖(y : F) - (y₀ : F)‖ < ‖(y₀ : F)‖ := by
    have : dist (y : F) (y₀ : F) < ‖(y₀ : F)‖ := hy
    rwa [dist_eq_norm] at this
  show (modulus (y : F) : ℝ) = (modulus (y₀ : F) : ℝ)
  rw [modulus_eq_norm p, modulus_eq_norm p]
  apply le_antisymm
  · have h1 := IsUltrametricDist.norm_add_le_max ((y : F) - (y₀ : F)) (y₀ : F)
    rw [sub_add_cancel] at h1
    exact h1.trans (max_le hy'.le le_rfl)
  · have h2 := IsUltrametricDist.norm_add_le_max ((y₀ : F) - (y : F)) (y : F)
    rw [sub_add_cancel] at h2
    rcases le_max_iff.mp h2 with h | h
    · rw [norm_sub_rev] at h
      exact absurd (lt_of_le_of_lt h hy') (lt_irrefl _)
    · exact h

end Ws28T0
p2m_reactivate "P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST.TSE"
end
p2m_reactivate "P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST.TSE"

noncomputable section
namespace T0FE

variable (p : HeightOneSpectrum (𝓞 ℚ))
local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)

attribute [local instance] LanglandsTunnell.TateLocal.localBorel
attribute [local instance] LanglandsTunnell.TateLocal.borelSpace_localBorel

theorem measurableEmbedding_unitsVal : MeasurableEmbedding (Units.val : Fˣ → F) := by
  have hms : (inferInstance : MeasurableSpace Fˣ) = MeasurableSpace.comap Units.val inferInstance := rfl
  refine ⟨fun a b h => Units.ext h, ?_, ?_⟩
  · exact measurable_iff_comap_le.2 le_rfl
  · intro s hs
    obtain ⟨t, ht, rfl⟩ := (id hs : ∃ t : Set F, MeasurableSet t ∧ Units.val ⁻¹' t = s)
    have : Units.val '' (Units.val ⁻¹' t : Set Fˣ) = t ∩ {x : F | x ≠ 0} := by
      ext x
      simp only [Set.mem_image, Set.mem_preimage, Set.mem_inter_iff, Set.mem_setOf_eq]
      constructor
      · rintro ⟨u, hu, rfl⟩; exact ⟨hu, u.ne_zero⟩
      · rintro ⟨hx, hx0⟩; exact ⟨Units.mk0 x hx0, by simpa using hx, by simp⟩
    rw [this]
    exact ht.inter (isClosed_singleton.measurableSet.compl)

theorem integral_comap_unitsVal (μF : Measure F) (G : F → ℂ) :
    (∫ a : Fˣ, G (a : F) ∂(Measure.comap Units.val (mulMeasure μF))) = ∫ x, G x ∂(mulMeasure μF) := by
  have hemb := measurableEmbedding_unitsVal p
  rw [← hemb.integral_map G, hemb.map_comap]
  congr 1
  apply Measure.restrict_eq_self_of_ae_mem
  have h0 : mulMeasure μF {(0 : F)} = 0 := by
    rw [mulMeasure, withDensity_apply _ (measurableSet_singleton 0), Measure.restrict_restrict (measurableSet_singleton 0)]
    simp
  rw [ae_iff, ← nonpos_iff_eq_zero, ← h0]
  refine le_of_eq (congrArg _ ?_)
  ext x
  simp only [Set.mem_setOf_eq, Set.mem_range, not_exists, Set.mem_singleton_iff]
  constructor
  · intro h; by_contra hx; exact h (Units.mk0 x hx) (by simp)
  · rintro rfl u hu; exact u.ne_zero hu

theorem localZeta_eq_integral_units (μF : Measure F) (f : F → ℂ) (χ χ' : Fˣ →* ℂˣ) (τ : ℝ) (z : ℂ)
    (hχ' : ∀ a : Fˣ, ((χ' a : ℂˣ) : ℂ) = ((χ a : ℂˣ) : ℂ) * ((modulus (a : F) : ℝ) : ℂ) ^ (τ : ℂ)) :
    localZeta μF f χ' z =
      ∫ a : Fˣ, f (a : F) * ((χ a : ℂˣ) : ℂ) * ((modulus (a : F) : ℝ) : ℂ) ^ (z + τ)
        ∂(Measure.comap Units.val (mulMeasure μF)) := by
  rw [localZeta, ← integral_comap_unitsVal p μF]
  congr 1; funext a
  rw [charExt_of_ne_zero χ' a.ne_zero, Units.mk0_val, hχ', Complex.cpow_add _ _ (Ws28T0.modulus_coe_ne_zero p a)]
  ring

theorem exists_hasConductorExponentAt_of_isLocallyConstant (χ : Fˣ →* ℂˣ) (hχ : IsLocallyConstant χ) :
    ∃ a : ℕ, HasConductorExponentAt ℚ p χ a := by
  classical

  have hopen : IsOpen {y : Fˣ | χ y = χ 1} := hχ.isOpen_fiber (χ 1)
  obtain ⟨V, hV, hVeq⟩ := (Units.isEmbedding_val₀ (G₀ := F)).isInducing.isOpen_iff.1 hopen
  have h1V : (1 : F) ∈ V := by
    have : (1 : Fˣ) ∈ Units.val ⁻¹' V := by rw [hVeq]; simp
    simpa using this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV 1 h1V
  have hq1 : (1 : ℝ) < (Ideal.absNorm p.asIdeal : ℝ) := ALLTWIST.TSE.one_lt_absNorm p
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt ε⁻¹ hq1
  have hP : ∃ n : ℕ, ∀ u ∈ higherUnitsAt ℚ p n, χ u = 1 := by
    refine ⟨m + 1, fun u hu => ?_⟩
    rw [mem_higherUnitsAt_iff] at hu
    obtain ⟨hu1, hu2⟩ := hu
    rcases hu2 with h0 | hle
    · omega
    · have hnorm : ‖(u : F) - 1‖ < ε := by
        by_cases hz : (u : F) - 1 = 0
        · rw [hz, norm_zero]; exact hε
        · obtain ⟨k, hk⟩ : ∃ k : ℤ, Valued.v ((u : F) - 1) = WithZero.exp k :=
            ⟨_, (WithZero.exp_log ((Valuation.ne_zero_iff _).2 hz)).symm⟩
          rw [ALLTWIST.TSE.norm_eq_zpow_of_valued p hk]
          rw [hk, WithZero.exp_le_exp] at hle
          have hqpos : (0 : ℝ) < (Ideal.absNorm p.asIdeal : ℝ) := by linarith
          calc (Ideal.absNorm p.asIdeal : ℝ) ^ k ≤ (Ideal.absNorm p.asIdeal : ℝ) ^ (-((m : ℕ) : ℤ)) :=
                zpow_le_zpow_right₀ hq1.le (by push_cast; omega)
            _ = ((Ideal.absNorm p.asIdeal : ℝ) ^ m)⁻¹ := by rw [zpow_neg, zpow_natCast]
            _ < ε := by
                rw [inv_lt_comm₀ (pow_pos hqpos m) hε]; exact hm
      have hmem : (u : F) ∈ V := hball (by rw [Metric.mem_ball, dist_eq_norm]; exact hnorm)
      have : u ∈ Units.val ⁻¹' V := hmem
      rw [hVeq] at this
      simpa using this
  refine ⟨Nat.find hP, Nat.find_spec hP, fun m' hm' => ?_⟩
  have := Nat.find_min hP hm'
  push_neg at this
  exact this

end T0FE
p2m_reactivate "P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST.TSE"
end
p2m_reactivate "P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST P2MW.S_LanglandsTunnell_TateLocal_exists_gamma_forall_localZeta_tateFourier_mul_eq_of_strip.ALLTWIST.TSE"

attribute [local instance] LanglandsTunnell.TateLocal.localBorel in
attribute [local instance] LanglandsTunnell.TateLocal.borelSpace_localBorel in
theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ))
    (μ : (p.adicCompletion ℚ)ˣ →* ℂˣ) (hμ : IsLocallyConstant μ) :
    letI := localBorel ℚ p
    ∃ (Γn Γd : Polynomial ℂ) (eΓ : ℤ), Γn ≠ 0 ∧ Γd ≠ 0 ∧
      ∀ (φ : p.adicCompletion ℚ → ℂ), IsSchwartzBruhat φ → ∀ s : ℂ,
        -1 - Real.logb (Ideal.absNorm p.asIdeal : ℝ) ‖((μ (NumberField.AdelicLevel.uniformizerUnit ℚ p) : ℂˣ) : ℂ)‖ < s.re →
        s.re < -Real.logb (Ideal.absNorm p.asIdeal : ℝ) ‖((μ (NumberField.AdelicLevel.uniformizerUnit ℚ p) : ℂˣ) : ℂ)‖ →
          (∫ a : (p.adicCompletion ℚ)ˣ,
              tateFourier (NumberField.StandardAddChar.psiLocal ℚ p) (selfDualHaarAt ℚ p) φ (a : p.adicCompletion ℚ) *
                ((μ⁻¹ a : ℂˣ) : ℂ) * ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 + s)
              ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) * Γd.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) =
            Γn.eval ((Ideal.absNorm p.asIdeal : ℂ) ^ (-s)) * (Ideal.absNorm p.asIdeal : ℂ) ^ ((eΓ : ℂ) * s) *
              (∫ a : (p.adicCompletion ℚ)ˣ,
                φ (a : p.adicCompletion ℚ) * ((μ a : ℂˣ) : ℂ) * ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (-s)
                ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p)))) := by
  classical
  letI : MeasurableSpace (p.adicCompletion ℚ) := localBorel ℚ p
  haveI : BorelSpace (p.adicCompletion ℚ) := borelSpace_localBorel ℚ p

  have hq1 : (1 : ℝ) < (Ideal.absNorm p.asIdeal : ℝ) := ALLTWIST.TSE.one_lt_absNorm p
  have hq0 : (0 : ℝ) < (Ideal.absNorm p.asIdeal : ℝ) := by linarith
  have hqne1 : (Ideal.absNorm p.asIdeal : ℝ) ≠ 1 := by linarith
  have hqC : (Ideal.absNorm p.asIdeal : ℂ) ≠ 0 := by exact_mod_cast hq0.ne'
  have hqRC : ((Ideal.absNorm p.asIdeal : ℝ) : ℂ) = (Ideal.absNorm p.asIdeal : ℂ) := by push_cast; rfl
  have hnormq : ∀ z : ℂ, ‖(Ideal.absNorm p.asIdeal : ℂ) ^ z‖ = (Ideal.absNorm p.asIdeal : ℝ) ^ z.re := by
    intro z; rw [← hqRC, Complex.norm_cpow_eq_rpow_re_of_pos hq0]

  set ϖ : (p.adicCompletion ℚ)ˣ := NumberField.AdelicLevel.uniformizerUnit ℚ p with hϖ
  set r : ℝ := ‖((μ ϖ : ℂˣ) : ℂ)‖ with hr
  have hr0 : 0 < r := by rw [hr]; exact norm_pos_iff.2 (Units.ne_zero _)
  set t₀ : ℝ := Real.logb (Ideal.absNorm p.asIdeal : ℝ) r with ht₀
  set η : (p.adicCompletion ℚ)ˣ →* ℂˣ := μ * Ws28T0.modPow p t₀ with hη
  have hηapply : ∀ a : (p.adicCompletion ℚ)ˣ, ((η a : ℂˣ) : ℂ) =
      ((μ a : ℂˣ) : ℂ) * ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (t₀ : ℂ) := by
    intro a; rw [hη, MonoidHom.mul_apply, Units.val_mul, Ws28T0.modPow_apply]
  have hηinv : ∀ a : (p.adicCompletion ℚ)ˣ, ((η⁻¹ a : ℂˣ) : ℂ) =
      ((μ⁻¹ a : ℂˣ) : ℂ) * ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ ((-t₀ : ℝ) : ℂ) := by
    intro a
    rw [MonoidHom.inv_apply, Units.val_inv_eq_inv_val, hηapply, MonoidHom.inv_apply, Units.val_inv_eq_inv_val, mul_inv,
      Complex.ofReal_neg, Complex.cpow_neg]

  have hmodϖ : (modulus (ϖ : p.adicCompletion ℚ) : ℝ) = (Ideal.absNorm p.asIdeal : ℝ)⁻¹ := by
    rw [ALLTWIST.TSE.coe_modulus_of_valued p (NumberField.AdelicLevel.valued_uniformizerUnit ℚ p), zpow_neg, zpow_one]
  have hη1 : ‖((η ϖ : ℂˣ) : ℂ)‖ = 1 := by
    rw [hηapply, norm_mul, hmodϖ, Complex.norm_cpow_eq_rpow_re_of_pos (inv_pos.2 hq0), Complex.ofReal_re,
      Real.inv_rpow hq0.le, ht₀, Real.rpow_logb hq0 hqne1 hr0, ← hr]
    exact mul_inv_cancel₀ hr0.ne'

  have hmodlc : IsLocallyConstant (fun y : (p.adicCompletion ℚ)ˣ => (Ws28T0.modPow p t₀ y : ℂˣ)) := by
    refine IsLocallyConstant.desc _ (Units.val : ℂˣ → ℂ) ?_ (fun a b h => Units.ext h)
    have : (Units.val ∘ fun y : (p.adicCompletion ℚ)ˣ => (Ws28T0.modPow p t₀ y : ℂˣ)) =
        (fun x : ℝ => ((x : ℂ)) ^ (t₀ : ℂ)) ∘ fun y : (p.adicCompletion ℚ)ˣ => (modulus (y : p.adicCompletion ℚ) : ℝ) := by
      funext y; simp [Function.comp, Ws28T0.modPow_apply]
    rw [this]
    exact (Ws28T0.isLocallyConstant_modulus_coe p).comp _
  have hηlc : IsLocallyConstant η := by
    have h1 := hμ.prodMk hmodlc
    have : (η : (p.adicCompletion ℚ)ˣ → ℂˣ) = (fun z : ℂˣ × ℂˣ => z.1 * z.2) ∘ fun y => (μ y, Ws28T0.modPow p t₀ y) := by
      funext y; rw [hη]; rfl
    rw [this]; exact h1.comp _

  obtain ⟨a, ha⟩ := T0FE.exists_hasConductorExponentAt_of_isLocallyConstant p η hηlc
  have hε : stdRootNumberAt ℚ p η ≠ 0 := by
    rcases Nat.eq_zero_or_pos a with h0 | hpos
    · rw [h0] at ha
      rw [LanglandsTunnell.TateLocal.stdRootNumberAt_eq_one_of_hasConductorExponentAt_zero ℚ p η ha hη1
        (LanglandsTunnell.TateLocal.addCharLevel_psiLocal_rat p) (LanglandsTunnell.TateLocal.psiLocal_ne_one ℚ p)]
      exact one_ne_zero
    · exact LanglandsTunnell.TateLocal.stdRootNumberAt_ne_zero_of_hasConductorExponentAt ℚ p η a hpos ha hη1

  have hZ : ∀ (φ : p.adicCompletion ℚ → ℂ) (s : ℂ),
      localZeta (selfDualHaarAt ℚ p) φ η (-s - (t₀ : ℂ)) =
        ∫ a : (p.adicCompletion ℚ)ˣ, φ (a : p.adicCompletion ℚ) * ((μ a : ℂˣ) : ℂ) *
          ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (-s) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) := by
    intro φ s
    rw [T0FE.localZeta_eq_integral_units p _ φ μ η t₀ _ hηapply, show -s - (t₀ : ℂ) + (t₀ : ℂ) = -s by ring]
  have hZd : ∀ (φ : p.adicCompletion ℚ → ℂ) (s : ℂ),
      localZeta (selfDualHaarAt ℚ p) (tateFourier (NumberField.StandardAddChar.psiLocal ℚ p) (selfDualHaarAt ℚ p) φ) η⁻¹
          (1 - (-s - (t₀ : ℂ))) =
        ∫ a : (p.adicCompletion ℚ)ˣ, tateFourier (NumberField.StandardAddChar.psiLocal ℚ p) (selfDualHaarAt ℚ p) φ
            (a : p.adicCompletion ℚ) * ((μ⁻¹ a : ℂˣ) : ℂ) *
          ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 + s) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) := by
    intro φ s
    rw [T0FE.localZeta_eq_integral_units p _ _ μ⁻¹ η⁻¹ (-t₀) _ hηinv,
      show (1 - (-s - (t₀ : ℂ))) + ((-t₀ : ℝ) : ℂ) = 1 + s by push_cast; ring]

  have hstrip : ∀ s : ℂ, -1 - t₀ < s.re → s.re < -t₀ → 0 < (-s - (t₀ : ℂ)).re ∧ (-s - (t₀ : ℂ)).re < 1 := by
    intro s h1 h2
    simp only [Complex.sub_re, Complex.neg_re, Complex.ofReal_re]
    constructor <;> linarith

  set cη : ℂ := ((η ϖ : ℂˣ) : ℂ) with hcη
  have hcηnorm : ‖cη‖ = 1 := hη1
  have hcη0 : cη ≠ 0 := Units.ne_zero _
  set E : ℂ := stdRootNumberAt ℚ p η * (Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * (1 / 2 + (t₀ : ℂ))) with hE
  have hE0 : E ≠ 0 := mul_ne_zero hε (by rw [Ne, Complex.cpow_eq_zero_iff, not_and_or]; exact Or.inl hqC)
  have hpowsplit : ∀ s : ℂ, (Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * (1 / 2 - (-s - (t₀ : ℂ)))) =
      (Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * (1 / 2 + (t₀ : ℂ))) * (Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * s) := by
    intro s; rw [← Complex.cpow_add _ _ hqC]; congr 1; ring
  have hηinv0 : HasConductorExponentAt ℚ p η 0 → HasConductorExponentAt ℚ p η⁻¹ 0 := by
    intro h; rw [hasConductorExponentAt_zero_iff] at h ⊢; intro u hu; rw [MonoidHom.inv_apply, h u hu, inv_one]
  have hηinv0' : ¬ HasConductorExponentAt ℚ p η 0 → ¬ HasConductorExponentAt ℚ p η⁻¹ 0 := by
    intro h h'; apply h; rw [hasConductorExponentAt_zero_iff] at h' ⊢; intro u hu
    have := h' u hu; rwa [MonoidHom.inv_apply, inv_eq_one] at this
  by_cases hun : HasConductorExponentAt ℚ p η 0
  ·
    set c : ℂ := cη * (Ideal.absNorm p.asIdeal : ℂ) ^ (t₀ : ℂ) with hc
    set d : ℂ := cη⁻¹ * (Ideal.absNorm p.asIdeal : ℂ) ^ (-(t₀ : ℂ) - 1) with hd
    refine ⟨Polynomial.C E * (Polynomial.X - Polynomial.C c), Polynomial.X - Polynomial.C d * Polynomial.X ^ 2, a,
      mul_ne_zero (Polynomial.C_ne_zero.2 hE0) (Polynomial.X_sub_C_ne_zero c), ?_, fun φ hφ s hs1 hs2 => ?_⟩
    · intro h
      have := congrArg (fun P : Polynomial ℂ => P.coeff 1) h
      simp [Polynomial.coeff_X, Polynomial.coeff_C_mul] at this
    · obtain ⟨ht0, ht1⟩ := hstrip s hs1 hs2
      have FE := LanglandsTunnell.CubicInduction.localZeta_tateFourier_mul_localLFactorAt_eq p η hηlc hη1 a ha φ hφ
        (-s - (t₀ : ℂ)) ht0 ht1
      rw [hZ, hZd, hpowsplit, localLFactorAt_of_hasConductorExponentAt_zero ℚ p hun,
        localLFactorAt_of_hasConductorExponentAt_zero ℚ p (hηinv0 hun)] at FE

      set A := ∫ a : (p.adicCompletion ℚ)ˣ, tateFourier (NumberField.StandardAddChar.psiLocal ℚ p) (selfDualHaarAt ℚ p) φ
            (a : p.adicCompletion ℚ) * ((μ⁻¹ a : ℂˣ) : ℂ) *
          ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (1 + s) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) with hA
      set B := ∫ a : (p.adicCompletion ℚ)ˣ, φ (a : p.adicCompletion ℚ) * ((μ a : ℂˣ) : ℂ) *
          ((modulus (a : p.adicCompletion ℚ) : ℝ) : ℂ) ^ (-s) ∂(Measure.comap Units.val (mulMeasure (selfDualHaarAt ℚ p))) with hB
      set X' : ℂ := (Ideal.absNorm p.asIdeal : ℂ) ^ (-s) with hX
      set Y' : ℂ := (Ideal.absNorm p.asIdeal : ℂ) ^ s with hY
      set W : ℂ := (Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * s) with hW
      have hXY : X' * Y' = 1 := by rw [hX, hY, ← Complex.cpow_add _ _ hqC, neg_add_cancel, Complex.cpow_zero]

      have e1 : ((η (NumberField.AdelicLevel.uniformizerUnit ℚ p) : ℂˣ) : ℂ) * (Ideal.absNorm p.asIdeal : ℂ) ^ (-(-s - (t₀ : ℂ))) =
          c * Y' := by
        rw [hc, hY, hcη, hϖ, show -(-s - (t₀ : ℂ)) = (t₀ : ℂ) + s by ring, Complex.cpow_add _ _ hqC]; ring
      have e2 : ((η⁻¹ (NumberField.AdelicLevel.uniformizerUnit ℚ p) : ℂˣ) : ℂ) * (Ideal.absNorm p.asIdeal : ℂ) ^ (-(1 - (-s - (t₀ : ℂ)))) =
          d * X' := by
        rw [hd, hX, hcη, hϖ, MonoidHom.inv_apply, Units.val_inv_eq_inv_val,
          show -(1 - (-s - (t₀ : ℂ))) = (-(t₀ : ℂ) - 1) + -s by ring, Complex.cpow_add _ _ hqC]; ring
      rw [e1, e2] at FE

      have hn1 : ‖c * Y'‖ < 1 := by
        rw [hc, hY, norm_mul, norm_mul, hcηnorm, one_mul, hnormq, hnormq, Complex.ofReal_re, ← Real.rpow_add hq0]
        exact Real.rpow_lt_one_of_one_lt_of_neg hq1 (by linarith)
      have hn2 : ‖d * X'‖ < 1 := by
        rw [hd, hX, norm_mul, norm_mul, norm_inv, hcηnorm, inv_one, one_mul, hnormq, hnormq, ← Real.rpow_add hq0]
        simp only [Complex.sub_re, Complex.neg_re, Complex.ofReal_re, Complex.one_re]
        exact Real.rpow_lt_one_of_one_lt_of_neg hq1 (by linarith)
      have h1 : (1 - c * Y') ≠ 0 := by
        intro h; have : c * Y' = 1 := by linear_combination -h
        rw [this, norm_one] at hn1; exact lt_irrefl _ hn1
      have h2 : (1 - d * X') ≠ 0 := by
        intro h; have : d * X' = 1 := by linear_combination -h
        rw [this, norm_one] at hn2; exact lt_irrefl _ hn2
      have h3 : (1 - d * X')⁻¹ * (1 - d * X') = 1 := inv_mul_cancel₀ h2
      have key : A * (1 - d * X') = E * W * B * (1 - c * Y') := by
        calc A * (1 - d * X') = A * (1 - c * Y')⁻¹ * (1 - c * Y') * (1 - d * X') := by rw [inv_mul_cancel_right₀ h1]
          _ = stdRootNumberAt ℚ p η * ((Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * (1 / 2 + (t₀ : ℂ))) * W) *
                ((1 - d * X')⁻¹ * B) * (1 - c * Y') * (1 - d * X') := by rw [FE]
          _ = E * W * B * (1 - c * Y') := by
              rw [hE]
              linear_combination (stdRootNumberAt ℚ p η * (Ideal.absNorm p.asIdeal : ℂ) ^ ((a : ℂ) * (1 / 2 + (t₀ : ℂ))) *
                W * B * (1 - c * Y')) * h3
      simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_pow]
      linear_combination X' * key - (E * W * B * c) * hXY
  ·
    refine ⟨Polynomial.C E, 1, a, Polynomial.C_ne_zero.2 hE0, one_ne_zero, fun φ hφ s hs1 hs2 => ?_⟩
    obtain ⟨ht0, ht1⟩ := hstrip s hs1 hs2
    have FE := LanglandsTunnell.CubicInduction.localZeta_tateFourier_mul_localLFactorAt_eq p η hηlc hη1 a ha φ hφ
      (-s - (t₀ : ℂ)) ht0 ht1
    rw [hZ, hZd, hpowsplit, localLFactorAt_of_not_hasConductorExponentAt_zero ℚ p hun,
      localLFactorAt_of_not_hasConductorExponentAt_zero ℚ p (hηinv0' hun)] at FE
    simp only [Polynomial.eval_C, Polynomial.eval_one]
    linear_combination FE

