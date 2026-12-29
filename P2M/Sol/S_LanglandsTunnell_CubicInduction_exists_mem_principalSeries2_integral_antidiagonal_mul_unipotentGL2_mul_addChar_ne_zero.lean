module
public import Mathlib
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries2
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-ext] IsDedekindDomain.HeightOneSpectrum.adicCompletion.ext
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_mem_principalSeries2_integral_antidiagonal_mul_unipotentGL2_mul_addChar_ne_zero

set_option autoImplicit false

open MeasureTheory IsDedekindDomain NumberField LanglandsTunnell.TateLocal LanglandsTunnell.CubicInduction AutomorphicForm Filter Topology Matrix

open scoped NNReal ENNReal Pointwise

noncomputable section

namespace LTJacquetNV

variable (p : HeightOneSpectrum (𝓞 ℚ))

local notation "F" => (HeightOneSpectrum.adicCompletion ℚ p)
local notation "G" => (GL (Fin 2) (HeightOneSpectrum.adicCompletion ℚ p))

attribute [local instance] LanglandsTunnell.TateLocal.localBorel
attribute [local instance] LanglandsTunnell.TateLocal.borelSpace_localBorel

private theorem toAdd_unzero_exp (n : ℤ) (h : (WithZero.exp n : WithZero (Multiplicative ℤ)) ≠ 0) :
    Multiplicative.toAdd (WithZero.unzero h) = n :=
  rfl

def ball (k : ℤ) : Set F := {y | Valued.v y ≤ WithZero.exp k}

theorem mem_ball {k : ℤ} {y : F} : y ∈ ball p k ↔ Valued.v y ≤ WithZero.exp k := Iff.rfl

variable {p} in
theorem valued_zpow (ϖ : Fˣ) (hϖ : Valued.v (ϖ : F) = WithZero.exp (-1 : ℤ)) (k : ℤ) :
    Valued.v (((ϖ ^ k : Fˣ) : F)) = WithZero.exp (-k) := by
  rw [Units.val_zpow_eq_zpow_val, map_zpow₀, hϖ, ← WithZero.exp_zsmul]
  congr 1
  ring

theorem ball_eq_setOf_le_valued {k : ℤ} {t : F} (hvt : Valued.v t = WithZero.exp k) :
    ball p k = {y : F | Valued.v y ≤ Valued.v t} := by
  rw [hvt]; rfl

theorem isOpen_ball' {k : ℤ} {t : F} (ht : t ≠ 0) (hvt : Valued.v t = WithZero.exp k) : IsOpen (ball p k) := by
  rw [ball_eq_setOf_le_valued p hvt]
  exact AdelicLevel.isOpen_setOf_valued_le p t ht

theorem ball_eq_smul {k : ℤ} (t : Fˣ) (hvt : Valued.v (t : F) = WithZero.exp k) :
    ball p k = t • ((HeightOneSpectrum.adicCompletionIntegers ℚ p : Set F)) := by
  ext y
  rw [mem_ball, Set.mem_smul_set]
  simp only [SetLike.mem_coe, HeightOneSpectrum.mem_adicCompletionIntegers]
  constructor
  · intro hy
    refine ⟨(t⁻¹ : Fˣ) • y, ?_, by simp⟩
    rw [Units.smul_def, smul_eq_mul, map_mul, Units.val_inv_eq_inv_val, map_inv₀, hvt]
    calc (WithZero.exp k)⁻¹ * Valued.v y ≤ (WithZero.exp k)⁻¹ * WithZero.exp k := mul_le_mul_right hy _
      _ = 1 := inv_mul_cancel₀ WithZero.exp_ne_zero
  · rintro ⟨z, hz, rfl⟩
    rw [Units.smul_def, smul_eq_mul, map_mul, hvt]
    calc WithZero.exp k * Valued.v z ≤ WithZero.exp k * 1 := mul_le_mul_right hz _
      _ = WithZero.exp k := mul_one _

theorem isCompact_ball {k : ℤ} (t : Fˣ) (hvt : Valued.v (t : F) = WithZero.exp k) : IsCompact (ball p k) := by
  rw [ball_eq_smul p t hvt, ← coe_integersPositiveCompacts ℚ p]
  exact (integersPositiveCompacts ℚ p).isCompact.smul _

def lowerUnip (y : F) : G where
  val := !![1, 0; y, 1]
  inv := !![1, 0; -y, 1]
  val_inv := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  inv_val := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

@[scoped simp] theorem lowerUnip_coe (y : F) : ((lowerUnip p y : G) : Matrix (Fin 2) (Fin 2) F) = !![1, 0; y, 1] := rfl

theorem diagonal2_coe' (a : Fin 2 → Fˣ) :
    ((diagonal2 p a : G) : Matrix (Fin 2) (Fin 2) F) = !![(a 0 : F), 0; 0, (a 1 : F)] := by
  rw [diagonal2_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

theorem unipotentGL2_eq (y : F) : (unipotentGL2 y : G) = upperUnipotent2 p y := by
  apply Units.ext
  rw [unipotentGL2_coe, upperUnipotent2_coe]

theorem eq_antidiagonal2 (w₀ : G) (hw₀ : (w₀ : Matrix (Fin 2) (Fin 2) F) = !![0, 1; 1, 0]) : w₀ = antidiagonal2 p := by
  apply Units.ext
  rw [hw₀, antidiagonal2_coe]

theorem coe_weyl_upper (y : F) :
    ((antidiagonal2 p * upperUnipotent2 p y : G) : Matrix (Fin 2) (Fin 2) F) = !![0, 1; 1, y] := by
  rw [Units.val_mul, upperUnipotent2_coe, antidiagonal2_coe, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

variable (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ))

theorem weyl_upper_mul_diagonal2 (y : F) (t : Fˣ) :
    antidiagonal2 p * upperUnipotent2 p y * diagonal2 p ![1, t]
      = diagonal2 p ![t, 1] * (antidiagonal2 p * upperUnipotent2 p (y * (t : F))) := by
  apply Units.ext
  rw [Units.val_mul, coe_weyl_upper, Units.val_mul, coe_weyl_upper, diagonal2_coe', diagonal2_coe',
    Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

theorem isLocallyConstant_char (η : Fˣ →* ℂˣ) {c : ℕ} (hη : ∀ u ∈ higherUnitsAt ℚ p c, η u = 1) :
    IsLocallyConstant η := by

  have hopen : ∃ V : Set Fˣ, IsOpen V ∧ (1 : Fˣ) ∈ V ∧ ∀ u ∈ V, η u = 1 := by
    obtain ⟨t, ht, hvt⟩ := AdelicLevel.exists_valued_eq_exp_neg (K := ℚ) p (c + 1)
    have hc1 : Continuous fun u : Fˣ => (u : F) - 1 := Units.continuous_val.sub continuous_const
    refine ⟨(fun u : Fˣ => (u : F) - 1) ⁻¹' {y | Valued.v y ≤ Valued.v t},
      (AdelicLevel.isOpen_setOf_valued_le p t ht).preimage hc1, ?_, ?_⟩
    · simp
    · intro u hu
      simp only [Set.mem_preimage, Set.mem_setOf_eq, hvt] at hu
      have hlt : Valued.v ((u : F) - 1) < 1 := by
        refine lt_of_le_of_lt hu ?_
        rw [← WithZero.exp_zero, WithZero.exp_lt_exp]
        push_cast
        omega
      apply hη
      refine ⟨?_, Or.inr (hu.trans ?_)⟩
      · have := Valuation.map_add_eq_of_lt_left (Valued.v : Valuation F _) (x := (1 : F)) (y := (u : F) - 1)
          (by rwa [Valuation.map_one])
        rw [Valuation.map_one, add_sub_cancel] at this
        exact this
      · rw [WithZero.exp_le_exp]
        push_cast
        omega
  obtain ⟨V, hV, h1V, hVker⟩ := hopen
  rw [IsLocallyConstant.iff_eventually_eq]
  intro a
  have hmem : (fun u => a * u) '' V ∈ 𝓝 a :=
    ((Homeomorph.mulLeft a).isOpenMap _ hV).mem_nhds ⟨1, h1V, by simp⟩
  filter_upwards [hmem] with b hb
  obtain ⟨u, hu, rfl⟩ := hb
  rw [map_mul, hVker u hu, mul_one]

variable (χ : Fin 2 → ((HeightOneSpectrum.adicCompletion ℚ p)ˣ →* ℂˣ))

theorem cellSection2_weyl_upper (y : F) :
    cellSection2 p χ (antidiagonal2 p * upperUnipotent2 p y)
      = if Valued.v y ≤ 1 then (((χ 0 (-1) : ℂˣ) : ℂ)) else 0 := by
  have hcorner : cornerEntry2 p (antidiagonal2 p * upperUnipotent2 p y) = 1 := by
    simp only [cornerEntry2, gl2Entry]
    rw [coe_weyl_upper]
    simp
  have h11 : gl2Entry p (antidiagonal2 p * upperUnipotent2 p y) 1 1 = y := by
    simp only [gl2Entry]
    rw [coe_weyl_upper]
    simp
  have hdet : gl2Det p (antidiagonal2 p * upperUnipotent2 p y) = -1 := by
    simp only [gl2Det]
    rw [coe_weyl_upper, Matrix.det_fin_two_of]
    ring
  have hmem : antidiagonal2 p * upperUnipotent2 p y ∈ cellCutoff2 p ↔ Valued.v y ≤ 1 := by
    simp only [cellCutoff2, Set.mem_setOf_eq, hcorner, h11, ne_eq, one_ne_zero, not_false_eq_true, div_one,
      true_and]
  by_cases hy : Valued.v y ≤ 1
  · rw [if_pos hy, cellSection2, Set.indicator_of_mem (hmem.mpr hy)]
    have h0 : charExt (χ 0) (-1 : F) = ((χ 0 (-1) : ℂˣ) : ℂ) := charExt_coe_units (χ 0) (-1)
    have h1 : charExt (χ 1) (1 : F) = ((χ 1 1 : ℂˣ) : ℂ) := charExt_coe_units (χ 1) 1
    simp only [cellValue2, hdet, hcorner, div_one, h0, h1, map_one, Units.val_one, norm_neg, norm_one,
      Real.sqrt_one, Complex.ofReal_one, mul_one]
  · rw [if_neg hy, cellSection2, Set.indicator_of_notMem (fun h => hy (hmem.mp h))]

def witness (t : Fˣ) : G → ℂ := fun h => cellSection2 p χ (h * diagonal2 p ![1, t])

theorem witness_mem (hχ : ∀ i, IsLocallyConstant (χ i)) (t : Fˣ) : witness p χ t ∈ principalSeries2 p χ :=
  rightTranslate2_mem_principalSeries2 (cellSection2_mem_principalSeries2 p χ hχ) (diagonal2 p ![1, t])

def cst (t : Fˣ) : ℂ := torusChar2 p χ ![t, 1] * halfModulus2 p ![t, 1] * ((χ 0 (-1) : ℂˣ) : ℂ)

theorem cst_ne_zero (t : Fˣ) : cst p χ t ≠ 0 := by
  refine mul_ne_zero (mul_ne_zero ?_ (halfModulus2_ne_zero p _)) (Units.ne_zero _)
  simp only [torusChar2]
  exact Finset.prod_ne_zero_iff.mpr fun i _ => Units.ne_zero _

theorem witness_weyl_upper (hχ : ∀ i, IsLocallyConstant (χ i)) (t : Fˣ) (y : F) :
    witness p χ t (antidiagonal2 p * upperUnipotent2 p y) =
      if Valued.v (y * (t : F)) ≤ 1 then cst p χ t else 0 := by
  unfold witness
  rw [weyl_upper_mul_diagonal2]
  obtain ⟨-, -, ht⟩ := mem_principalSeries2_iff.mp (cellSection2_mem_principalSeries2 p χ hχ)
  rw [ht, cellSection2_weyl_upper]
  unfold cst
  split_ifs <;> ring

theorem main (cχ : Fin 2 → ℕ)
    (hcχ : ∀ i, ∀ u ∈ higherUnitsAt ℚ p (cχ i), χ i u = 1)
    (θ : AddChar F ℂ) (hθk : ∃ k : ℤ, ∀ y : F, Valued.v y ≤ WithZero.exp k → θ y = 1)
    (ν : Measure F) [ν.IsAddHaarMeasure] :
    ∃ f ∈ principalSeries2 p χ,
      Integrable (fun y : F => f (antidiagonal2 p * upperUnipotent2 p y) * θ y) ν ∧
      ∫ y, f (antidiagonal2 p * upperUnipotent2 p y) * θ y ∂ν ≠ 0 := by
  have hχ : ∀ i, IsLocallyConstant (χ i) := fun i => isLocallyConstant_char p (χ i) (hcχ i)
  obtain ⟨k, hk⟩ := hθk

  set ϖ : Fˣ := AdelicLevel.uniformizerUnit ℚ p with hϖdef
  have hϖ : Valued.v (ϖ : F) = WithZero.exp (-1 : ℤ) := AdelicLevel.valued_uniformizerUnit ℚ p
  set t : Fˣ := ϖ ^ k with htdef
  have hvt : Valued.v (t : F) = WithZero.exp (-k) := valued_zpow ϖ hϖ k
  have hset : ∀ y : F, Valued.v (y * (t : F)) ≤ 1 ↔ y ∈ ball p k := by
    intro y
    rw [mem_ball, map_mul, hvt, WithZero.exp_neg, mul_inv_le_iff₀ (WithZero.exp_pos), one_mul]
  refine ⟨witness p χ t, witness_mem p χ hχ t, ?_⟩

  have hpt : ∀ y : F, witness p χ t (antidiagonal2 p * upperUnipotent2 p y) * θ y =
      (ball p k).indicator (fun _ => cst p χ t) y := by
    intro y
    rw [witness_weyl_upper p χ hχ t y]
    by_cases hy : y ∈ ball p k
    · rw [if_pos ((hset y).mpr hy), Set.indicator_of_mem hy, hk y hy, mul_one]
    · rw [if_neg (fun h => hy ((hset y).mp h)), Set.indicator_of_notMem hy, zero_mul]
  simp_rw [hpt]
  have hcpt : IsCompact (ball p k) := isCompact_ball p (ϖ ^ (-k)) (by rw [valued_zpow ϖ hϖ, neg_neg])
  have hopen : IsOpen (ball p k) := isOpen_ball' p (Units.ne_zero (ϖ ^ (-k))) (by rw [valued_zpow ϖ hϖ, neg_neg])
  have hmeas : MeasurableSet (ball p k) := hopen.measurableSet
  refine ⟨?_, ?_⟩
  · exact (integrable_indicator_iff hmeas).mpr (integrableOn_const hcpt.measure_lt_top.ne)
  · rw [integral_indicator_const _ hmeas, Complex.real_smul]
    refine mul_ne_zero ?_ (cst_ne_zero p χ t)
    have hpos : 0 < ν (ball p k) := hopen.measure_pos ν ⟨0, by simp [mem_ball]⟩
    have hfin : ν (ball p k) < ⊤ := hcpt.measure_lt_top
    exact_mod_cast (ENNReal.toReal_pos hpos.ne' hfin.ne).ne'

end LTJacquetNV
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_mem_principalSeries2_integral_antidiagonal_mul_unipotentGL2_mul_addChar_ne_zero.LTJacquetNV"

open LTJacquetNV in
theorem solution (p : HeightOneSpectrum (𝓞 ℚ))
    (χ : Fin 2 → ((p.adicCompletion ℚ)ˣ →* ℂˣ)) (cχ : Fin 2 → ℕ)
    (hcχ : ∀ i, ∀ u ∈ LanglandsTunnell.TateLocal.higherUnitsAt ℚ p (cχ i), χ i u = 1)
    (w₀ : GL (Fin 2) (p.adicCompletion ℚ))
    (hw₀ : (w₀ : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) = !![0, 1; 1, 0])
    (θ : AddChar (p.adicCompletion ℚ) ℂ)
    (hθk : ∃ k : ℤ, ∀ y : p.adicCompletion ℚ, Valued.v y ≤ WithZero.exp k → θ y = 1) :
    letI := localBorel ℚ p
    ∀ (ν : Measure (p.adicCompletion ℚ)) [ν.IsAddHaarMeasure],
      ∃ f ∈ principalSeries2 p χ,
        Integrable (fun y : p.adicCompletion ℚ => f (w₀ * unipotentGL2 y) * θ y) ν ∧
        ∫ y, f (w₀ * unipotentGL2 y) * θ y ∂ν ≠ 0 := by
  intro ν _
  have hw := eq_antidiagonal2 p w₀ hw₀
  subst hw
  simp_rw [unipotentGL2_eq p]
  exact main p χ cχ hcχ θ hθk ν
