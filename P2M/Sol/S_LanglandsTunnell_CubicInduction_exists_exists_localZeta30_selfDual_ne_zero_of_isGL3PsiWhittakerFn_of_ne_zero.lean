module
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_exists_localZeta30_selfDual_ne_zero_of_isGL3PsiWhittakerFn_of_ne_zero

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.deprecated false

noncomputable section

open IsDedekindDomain NumberField MeasureTheory
open scoped WithZero Pointwise Topology

namespace LTZeta30

section Valuation

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "F" => HeightOneSpectrum.adicCompletion K v

theorem exists_uniformizer :
    ∃ ϖ : F, Valued.v ϖ = WithZero.exp (-1 : ℤ) := by
  obtain ⟨π, hπ⟩ := HeightOneSpectrum.valuation_exists_uniformizer K v
  exact ⟨((WithVal.equiv (HeightOneSpectrum.valuation K v)).symm π : F),
    by rw [HeightOneSpectrum.valuedAdicCompletion_eq_valuation']; exact hπ⟩

variable {v}

theorem uniformizer_ne_zero {ϖ : F} (hϖ : Valued.v ϖ = WithZero.exp (-1 : ℤ)) : ϖ ≠ 0 := by
  intro h; rw [h, Valuation.map_zero] at hϖ; exact WithZero.exp_ne_zero hϖ.symm

theorem v_uniformizer_zpow {ϖ : F} (hϖ : Valued.v ϖ = WithZero.exp (-1 : ℤ)) (j : ℤ) :
    Valued.v (ϖ ^ j) = WithZero.exp (-j) := by
  rw [map_zpow₀, hϖ, ← WithZero.exp_zsmul]
  congr 1
  simp

theorem v_add_le {x y : F} {γ : ℤᵐ⁰} (hx : Valued.v x ≤ γ) (hy : Valued.v y ≤ γ) :
    Valued.v (x + y) ≤ γ :=
  (Valuation.map_add _ x y).trans (max_le hx hy)

variable (v) in

def ballSub (m : ℤ) : AddSubgroup F where
  carrier := {x | Valued.v x ≤ WithZero.exp m}
  add_mem' hx hy := v_add_le hx hy
  zero_mem' := by simp
  neg_mem' hx := by simpa only [Set.mem_setOf_eq, Valuation.map_neg] using hx

theorem coe_ballSub (m : ℤ) : (ballSub v m : Set F) = {x | Valued.v x ≤ WithZero.exp m} := rfl

theorem isOpen_ballSub (m : ℤ) : IsOpen (ballSub v m : Set F) := by
  obtain ⟨ϖ, hϖ⟩ := exists_uniformizer v
  have hset : (ballSub v m : Set F) =
      (fun x => ϖ ^ m * x) ⁻¹' (v.adicCompletionIntegers K : Set F) := by
    ext x
    simp only [coe_ballSub, Set.mem_setOf_eq, Set.mem_preimage, SetLike.mem_coe,
      HeightOneSpectrum.mem_adicCompletionIntegers, Valuation.map_mul, v_uniformizer_zpow hϖ]
    constructor
    · intro h
      calc (WithZero.exp m)⁻¹ * Valued.v x ≤ (WithZero.exp m)⁻¹ * WithZero.exp m :=
            mul_le_mul_right h _
        _ = 1 := inv_mul_cancel₀ WithZero.exp_ne_zero
    · intro h
      calc Valued.v x = WithZero.exp m * ((WithZero.exp m)⁻¹ * Valued.v x) := by
            rw [← mul_assoc, mul_inv_cancel₀ WithZero.exp_ne_zero, one_mul]
        _ ≤ WithZero.exp m * 1 := mul_le_mul_right h _
        _ = WithZero.exp m := mul_one _
  rw [hset]
  exact (Valued.isOpen_valuationSubring _).preimage (continuous_const_mul _)

theorem isCompact_ballSub (m : ℤ) : IsCompact (ballSub v m : Set F) := by
  obtain ⟨ϖ, hϖ⟩ := exists_uniformizer v
  have hϖ0 := uniformizer_ne_zero hϖ
  have hO : IsCompact (v.adicCompletionIntegers K : Set F) :=
    isCompact_iff_compactSpace.mpr (show CompactSpace (v.adicCompletionIntegers K) from inferInstance)
  have hset : (ballSub v m : Set F) = (fun x => ϖ ^ (-m) * x) '' (v.adicCompletionIntegers K : Set F) := by
    ext x
    simp only [coe_ballSub, Set.mem_setOf_eq, Set.mem_image, SetLike.mem_coe,
      HeightOneSpectrum.mem_adicCompletionIntegers]
    constructor
    · intro h
      refine ⟨ϖ ^ m * x, ?_, ?_⟩
      · rw [Valuation.map_mul, v_uniformizer_zpow hϖ, WithZero.exp_neg]
        calc (WithZero.exp m)⁻¹ * Valued.v x ≤ (WithZero.exp m)⁻¹ * WithZero.exp m :=
              mul_le_mul_right h _
          _ = 1 := inv_mul_cancel₀ WithZero.exp_ne_zero
      · rw [← mul_assoc, ← zpow_add₀ hϖ0, neg_add_cancel, zpow_zero, one_mul]
    · rintro ⟨y, hy, rfl⟩
      rw [Valuation.map_mul, v_uniformizer_zpow hϖ, neg_neg]
      calc WithZero.exp m * Valued.v y ≤ WithZero.exp m * 1 := mul_le_mul_right hy _
        _ = WithZero.exp m := mul_one _
  rw [hset]
  exact hO.image (continuous_const_mul _)

end Valuation

section Quot

variable {K : Type} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

local notation "F" => HeightOneSpectrum.adicCompletion K v

abbrev BQ (m m' : ℤ) : Type := (ballSub v m) ⧸ (ballSub v m').addSubgroupOf (ballSub v m)

scoped instance finite_BQ (m m' : ℤ) : Finite (BQ v m m') := by
  haveI : CompactSpace (ballSub v m) := isCompact_iff_compactSpace.mp (isCompact_ballSub m)
  exact AddSubgroup.quotient_finite_of_isOpen _
    (AddSubgroup.addSubgroupOf_isOpen _ _ (isOpen_ballSub m'))

scoped instance fintype_BQ (m m' : ℤ) : Fintype (BQ v m m') := Fintype.ofFinite _

variable {v}

def rep {m m' : ℤ} (q : BQ v m m') : F := ((Quotient.out q : ballSub v m) : F)

end Quot

section GL3

open LanglandsTunnell.CubicInduction Matrix

variable {A : Type*} [CommRing A]

end GL3

section Whittaker

open LanglandsTunnell.CubicInduction Matrix

variable {K : Type} [Field K] [NumberField K] {v : HeightOneSpectrum (𝓞 K)}

local notation "F" => HeightOneSpectrum.adicCompletion K v
local notation "G" => GL (Fin 3) (HeightOneSpectrum.adicCompletion K v)

end Whittaker

section MeasureEngine

open LanglandsTunnell.TateLocal

attribute [local instance] LanglandsTunnell.TateLocal.localBorel LanglandsTunnell.TateLocal.borelSpace_localBorel

variable {K : Type} [Field K] [NumberField K] {v : HeightOneSpectrum (𝓞 K)}

local notation "F" => HeightOneSpectrum.adicCompletion K v

end MeasureEngine

section Assembly

open LanglandsTunnell.CubicInduction LanglandsTunnell.TateLocal

attribute [local instance] LanglandsTunnell.TateLocal.localBorel LanglandsTunnell.TateLocal.borelSpace_localBorel

variable {v : HeightOneSpectrum (𝓞 ℚ)}

local notation "F" => HeightOneSpectrum.adicCompletion ℚ v

end Assembly

end LTZeta30
p2m_reactivate "P2MW.S_LanglandsTunnell_CubicInduction_exists_exists_localZeta30_selfDual_ne_zero_of_isGL3PsiWhittakerFn_of_ne_zero.LTZeta30"

open IsDedekindDomain NumberField NumberField.TateGlobal LanglandsTunnell.TateLocal MeasureTheory
open LanglandsTunnell.CubicInduction

