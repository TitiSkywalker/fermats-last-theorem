module
public import Mathlib
public import Definitions.Def_AutomorphicForm_TranslateSpanOccurrence
public import Definitions.Def_LanglandsTunnell_JLConverse
public import Definitions.Def_AutomorphicForm_ArchDerivCasimir
public import Theorems.Thm_AutomorphicForm_SmoothCuspRealizationAt_exists_twist_rpow_absNorm_exceptionalSet_eq_toFun_eq_ideleNorm_det_rpow_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_archOccursInClassOf_whittakerCoefficient_fibre_eq_archW_twist_of_archOccursInClassOf_rat
attribute [-instance] LanglandsTunnell.isScalarTower_fixFldDetKer_fixFldQuatH_L LanglandsTunnell.isScalarTower_rat_fixFldSylowH_fixFldQuatH LanglandsTunnell.detKer_normal LanglandsTunnell.isScalarTower_rat_fixFldDetKer_fixFldQuatH LanglandsTunnell.algebra_fixFldDetKer_fixFldQuatH LanglandsTunnell.isScalarTower_fixFldSylowH_fixFldQuatH_L LanglandsTunnell.algebra_fixFldSylowH_fixFldQuatH LanglandsTunnell.Lift48.instDecidablePredMatIsProjOrder LanglandsTunnell.Lift48.instDecidablePredMatIsPM1 instCountableOfNumberField_definitions instFiniteResidueFieldAdicCompletionRingOfIntegersWithZeroMultiplicativeInt_definitions NumberField.instCompactSpaceAdicCompletionIntegers Rat.adicCompletion.locallyCompactSpace NumberField.instFiniteResidueFieldAdicCompletionIntegers instWeaklyLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions instLocallyCompactSpaceAdicCompletionRingOfIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instDimensionLEOneSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.instLiesOverSubtypeAdicCompletionMemValuationSubringAdicCompletionIntegersCompletionIdealAsIdeal IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsPrincipalIdealRingSubtypeMemValuationSubringAdicCompletionIntegers_definitions IsDedekindDomain.HeightOneSpectrum.adicCompletion.instIsDiscreteValuationRingSubtypeMemSubringIntegerWithZeroMultiplicativeInt_definitions IsDedekindDomain.HeightOneSpectrum.instIsRankOneDiscreteWithZeroMultiplicativeIntAdicCompletionV_definitions
attribute [-simp] AutomorphicForm.JPSSCubicLiftPackage.mk.sizeOf_spec AutomorphicForm.formalBaseChange_a AutomorphicForm.JPSSCubicLiftPackage.mk.injEq AutomorphicForm.formalBaseChange_b AutomorphicForm.fnTwist_zero AutomorphicForm.fnTwist_apply

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

noncomputable section

namespace Ws23
namespace T1

open IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.AdelicBox AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering NumberField.InfinitePlace NumberField.InfinitePlace.Completion

open NumberField.TateGlobal NumberField.AdelicVolume Matrix
open LanglandsTunnell LanglandsTunnell.RealArchParam
open scoped Classical

variable {F : Type} [Field F] [NumberField F]

theorem agrees_twist {Θ' Θ : HeckeEigensystem F ℂ} (h : Θ'.AgreesAwayFromFinite Θ) (χ : HeightOneSpectrum (𝓞 F) → ℂ) :
    (Θ'.twist χ).AgreesAwayFromFinite (Θ.twist χ) := by
  obtain ⟨S, hS⟩ := h
  exact ⟨S, fun v hv => ⟨by rw [HeckeEigensystem.twist_a, HeckeEigensystem.twist_a, (hS v hv).1],
    by rw [HeckeEigensystem.twist_b, HeckeEigensystem.twist_b, (hS v hv).2]⟩⟩

def nu (g : AdelicGL2 (𝓞 F) F) : ℝ := ideleNorm F (Matrix.GeneralLinearGroup.det g)

theorem nu_pos (g : AdelicGL2 (𝓞 F) F) : 0 < nu g := ideleNorm_pos _

theorem nu_mul (g h : AdelicGL2 (𝓞 F) F) : nu (g * h) = nu g * nu h := by
  simp only [nu, map_mul, ideleNorm_mul]

def twistFn (t : ℝ) (φ : AdelicGL2 (𝓞 F) F → ℂ) : AdelicGL2 (𝓞 F) F → ℂ := fun g => ((nu g ^ t : ℝ) : ℂ) * φ g

theorem eq_of_glArch_eq_of_glFin_eq {a b : AdelicGL2 (𝓞 F) F}
    (hA : glArch (𝓞 F) F a = glArch (𝓞 F) F b) (hF : glFin (𝓞 F) F a = glFin (𝓞 F) F b) : a = b := by
  apply Units.ext
  ext i j
  refine Prod.ext ?_ ?_
  · have := congrArg (fun m : GL (Fin 2) (InfiniteAdeleRing F) => (m : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)) i j) hA
    simpa only [glArch_apply] using this
  · have := congrArg (fun m : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F) => (m : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)) i j) hF
    simpa only [glFin_apply] using this

def finPart (g : AdelicGL2 (𝓞 F) F) : AdelicGL2 (𝓞 F) F := (adelicArchGLIncl F (glArch (𝓞 F) F g))⁻¹ * g

theorem glArch_finPart (g : AdelicGL2 (𝓞 F) F) : glArch (𝓞 F) F (finPart g) = 1 := by
  simp only [finPart, map_mul, map_inv, glArch_adelicArchGLIncl, inv_mul_cancel]

theorem glFin_finPart (g : AdelicGL2 (𝓞 F) F) : glFin (𝓞 F) F (finPart g) = glFin (𝓞 F) F g := by
  simp only [finPart, map_mul, map_inv, glFin_adelicArchGLIncl, inv_one, one_mul]

theorem finPart_congr {g g' : AdelicGL2 (𝓞 F) F} (h : glFin (𝓞 F) F g = glFin (𝓞 F) F g') : finPart g = finPart g' :=
  eq_of_glArch_eq_of_glFin_eq (by rw [glArch_finPart, glArch_finPart]) (by rw [glFin_finPart, glFin_finPart, h])

theorem archLift_mul_finPart (g : AdelicGL2 (𝓞 F) F) : adelicArchGLIncl F (glArch (𝓞 F) F g) * finPart g = g := by
  rw [finPart, mul_inv_cancel_left]

theorem nu_adelicArchGLIncl (g : AdelicGL2 (𝓞 F) F) :
    nu (adelicArchGLIncl F (glArch (𝓞 F) F g)) = ∏ w : InfinitePlace F, archDetNorm w g ^ w.mult := by
  unfold nu
  rw [NumberField.TateGlobal.ideleNorm_det_eq_prod_archDetNorm_pow_mult F _
    (by rw [glFin_adelicArchGLIncl]; exact Subgroup.one_mem _)]
  refine Finset.prod_congr rfl fun w _ => ?_
  simp only [archDetNorm, glArch_adelicArchGLIncl]

theorem nu_eq_prod_mul (g : AdelicGL2 (𝓞 F) F) :
    nu g = (∏ w : InfinitePlace F, archDetNorm w g ^ w.mult) * nu (finPart g) := by
  conv_lhs => rw [← archLift_mul_finPart g]
  rw [nu_mul, nu_adelicArchGLIncl]

theorem whittakerCoefficient_twistFn (pins : CarrierPins F) (ψ : AddChar (AdeleRing (𝓞 F) F) ℂ)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (t : ℝ) (α : F) (g : AdelicGL2 (𝓞 F) F) :
    whittakerCoefficient F pins ψ (twistFn t φ) α g = ((nu g ^ t : ℝ) : ℂ) * whittakerCoefficient F pins ψ φ α g := by
  letI := pins.nS
  simp only [whittakerCoefficient, twistFn]
  have e : ∀ x : AdeleRing (𝓞 F) F, nu (unipotentGL2 x * g) = nu g := fun x => by
    unfold nu
    rw [map_mul]
    have hdet : Matrix.GeneralLinearGroup.det (unipotentGL2 x : AdelicGL2 (𝓞 F) F) = 1 := by
      apply Units.ext
      rw [Matrix.GeneralLinearGroup.val_det_apply, unipotentGL2_coe, Matrix.det_fin_two_of]
      simp
    rw [hdet, one_mul]
  simp_rw [e, mul_assoc]
  exact MeasureTheory.integral_const_mul _ _

theorem rat_isReal (w : InfinitePlace ℚ) : w.IsReal :=
  (Subsingleton.elim w Rat.infinitePlace) ▸ Rat.isReal_infinitePlace

open LanglandsTunnell.Converse in
theorem abs_det_realComponent {K : Type} [Field K] [NumberField K] {w : InfinitePlace K} (hw : w.IsReal) (g : AdelicGL2 (𝓞 K) K) :
    |(realComponent w hw g).det| = archDetNorm w g := by
  have e : realComponent w hw g = (ringEquivRealOfIsReal hw).toRingHom.mapMatrix
      ((archComponent K w (glArch (𝓞 K) K g) : GL (Fin 2) w.Completion) : Matrix (Fin 2) (Fin 2) w.Completion) := by
    ext i j; rfl
  rw [e, ← RingHom.map_det, ← Real.norm_eq_abs]
  exact norm_ringEquivRealOfIsReal hw _

open LanglandsTunnell.Converse in
theorem archW_twist (P : RealArchParam) (archC : ∀ w : InfinitePlace ℚ, w.IsComplex → ComplexArchParam)
    (dR : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal), ArchDatumR P)
    (dC : ∀ (w : InfinitePlace ℚ) (hw : w.IsComplex), ArchDatumC (archC w hw))
    (t : ℝ)
    (dR' : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal), ArchDatumR (P.twist (t : ℂ) 0))
    (hW' : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal) (g : Matrix (Fin 2) (Fin 2) ℝ),
      (dR' w hw).W g = (((|g.det| ^ t : ℝ)) : ℂ) * (dR w hw).W g)
    (g : AdelicGL2 (𝓞 ℚ) ℚ) :
    archW (fun _ _ => P.twist (t : ℂ) 0) archC dR' dC g =
      (((∏ w : InfinitePlace ℚ, archDetNorm w g ^ w.mult) ^ t : ℝ) : ℂ) * archW (fun _ _ => P) archC dR dC g := by
  unfold archW
  have h1 : ∀ w : InfinitePlace ℚ, (if hw : w.IsReal then (dR' w hw).W (realComponent w hw g)
      else (dC w (not_isReal_iff_isComplex.mp hw)).W (complexComponent w (not_isReal_iff_isComplex.mp hw) g)) =
      (((archDetNorm w g ^ w.mult) ^ t : ℝ) : ℂ) *
        (if hw : w.IsReal then (dR w hw).W (realComponent w hw g)
          else (dC w (not_isReal_iff_isComplex.mp hw)).W (complexComponent w (not_isReal_iff_isComplex.mp hw) g)) := by
    intro w
    rw [dif_pos (rat_isReal w), dif_pos (rat_isReal w), hW', abs_det_realComponent, NumberField.InfinitePlace.mult,
      if_pos (rat_isReal w), pow_one]
  simp_rw [h1]
  rw [Finset.prod_mul_distrib, ← Complex.ofReal_prod, Real.finsetProd_rpow _ _ (fun w _ => pow_nonneg (archDetNorm_pos w g).le _)]

open LanglandsTunnell.Converse in
theorem mainF (c u d₁ d₂ : ℝ) (T : Finset (AdelicGL2 (𝓞 ℚ) ℚ))
    (hd₁ : 0 < d₁)
    (Φ : HeckeEigensystem ℚ ℂ)
    (P : RealArchParam) (archC : ∀ w : InfinitePlace ℚ, w.IsComplex → ComplexArchParam)
    (dR : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal), ArchDatumR P)
    (dC : ∀ (w : InfinitePlace ℚ) (hw : w.IsComplex), ArchDatumC (archC w hw))
    (t : ℝ)
    (dR' : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal), ArchDatumR (P.twist (t : ℂ) 0))
    (hW' : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal) (g : Matrix (Fin 2) (Fin 2) ℝ),
      (dR' w hw).W g = (((|g.det| ^ t : ℝ)) : ℂ) * (dR w hw).W g)
    (hWF : ArchOccursInClassOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂) Φ
        (fun φ => ∃ g₀ : AdelicGL2 (𝓞 ℚ) ℚ,
          (∃ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ ∧
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g ≠ 0) ∧
          ∃ z : ℂ, ∀ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ →
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g =
              (((∏ v : InfinitePlace ℚ, NumberField.AdelicVolume.archDetNorm v g ^ v.mult) ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) *
                archW (fun _ _ => P) archC dR dC g * z)) :
    ArchOccursInClassOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂) (Φ.twist (fun v : HeightOneSpectrum (𝓞 ℚ) => (((Ideal.absNorm v.asIdeal : ℝ) ^ (-t) : ℝ) : ℂ)))
        (fun φ => ∃ g₀ : AdelicGL2 (𝓞 ℚ) ℚ,
          (∃ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ ∧
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g ≠ 0) ∧
          ∃ z : ℂ, ∀ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ →
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g =
              (((∏ v : InfinitePlace ℚ, NumberField.AdelicVolume.archDetNorm v g ^ v.mult) ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) *
                archW (fun _ _ => P.twist (t : ℂ) 0) archC dR' dC g * z) := by
  obtain ⟨Θ', hΘ', R, hR, g₀, ⟨g₁, hg₁, hne⟩, z, hz⟩ := hWF
  obtain ⟨R', hR', -, hfun⟩ :=
    AutomorphicForm.SmoothCuspRealizationAt.exists_twist_rpow_absNorm_exceptionalSet_eq_toFun_eq_ideleNorm_det_rpow_mul ℚ c u d₁ d₂ T
      hd₁ Θ' R hR t
  have hfun' : R'.toFun = twistFn t R.toFun := funext hfun
  refine ⟨_, agrees_twist hΘ' _, R', hR', g₀, ⟨g₁, hg₁, ?_⟩, ((nu (finPart g₀) ^ t : ℝ) : ℂ) * z, fun g hg => ?_⟩
  · rw [hfun', whittakerCoefficient_twistFn]
    exact mul_ne_zero (Complex.ofReal_ne_zero.2 (Real.rpow_pos_of_pos (nu_pos g₁) t).ne') hne
  · rw [hfun', whittakerCoefficient_twistFn, hz g hg, archW_twist P archC dR dC t dR' hW', nu_eq_prod_mul, finPart_congr hg,
      Real.mul_rpow (Finset.prod_nonneg fun w _ => pow_nonneg (archDetNorm_pos w g).le _) (nu_pos _).le,
      Complex.ofReal_mul]
    ring

end Ws23.T1

end

open IsDedekindDomain NumberField NumberField.AdelicLevel NumberField.AdelicBox AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering NumberField.InfinitePlace NumberField.InfinitePlace.Completion

open NumberField.TateGlobal
open LanglandsTunnell LanglandsTunnell.RealArchParam LanglandsTunnell.Converse

theorem solution
    (c u d₁ d₂ : ℝ) (T : Finset (AdelicGL2 (𝓞 ℚ) ℚ))
    (hd₁ : 0 < d₁)
    (Φ : HeckeEigensystem ℚ ℂ)
    (P : RealArchParam) (archC : ∀ w : InfinitePlace ℚ, w.IsComplex → ComplexArchParam)
    (dR : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal), ArchDatumR P)
    (dC : ∀ (w : InfinitePlace ℚ) (hw : w.IsComplex), ArchDatumC (archC w hw))
    (t : ℝ)
    (dR' : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal), ArchDatumR (P.twist (t : ℂ) 0))
    (hW' : ∀ (w : InfinitePlace ℚ) (hw : w.IsReal) (g : Matrix (Fin 2) (Fin 2) ℝ),
      (dR' w hw).W g = (((|g.det| ^ t : ℝ)) : ℂ) * (dR w hw).W g)
    (hWF : ArchOccursInClassOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂) Φ
        (fun φ => ∃ g₀ : AdelicGL2 (𝓞 ℚ) ℚ,
          (∃ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ ∧
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g ≠ 0) ∧
          ∃ z : ℂ, ∀ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ →
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g =
              (((∏ v : InfinitePlace ℚ, NumberField.AdelicVolume.archDetNorm v g ^ v.mult) ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) *
                archW (fun _ _ => P) archC dR dC g * z)) :
    ArchOccursInClassOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂) (Φ.twist (fun v : HeightOneSpectrum (𝓞 ℚ) => (((Ideal.absNorm v.asIdeal : ℝ) ^ (-t) : ℝ) : ℂ)))
        (fun φ => ∃ g₀ : AdelicGL2 (𝓞 ℚ) ℚ,
          (∃ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ ∧
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g ≠ 0) ∧
          ∃ z : ℂ, ∀ g : AdelicGL2 (𝓞 ℚ) ℚ, glFin (𝓞 ℚ) ℚ g = glFin (𝓞 ℚ) ℚ g₀ →
            whittakerCoefficient ℚ
              (productionPinsOf ℚ (⋃ x ∈ T, (· * x) '' centreCutSiegelSet ℚ c u d₁ d₂)
            (fun N => levelOne (𝓞 ℚ) ℚ N ⊓ finiteAdelicGL2Subgroup ℚ) (fun v => heckeGen (𝓞 ℚ) ℚ v) (adelicBox ℚ))
              (NumberField.StandardAddChar.stdAddChar ℚ) φ 1 g =
              (((∏ v : InfinitePlace ℚ, NumberField.AdelicVolume.archDetNorm v g ^ v.mult) ^ (-(1 / 2 : ℝ)) : ℝ) : ℂ) *
                archW (fun _ _ => P.twist (t : ℂ) 0) archC dR' dC g * z) :=
  Ws23.T1.mainF c u d₁ d₂ T hd₁ Φ P archC dR dC t dR' hW' hWF
