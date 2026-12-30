module
public import Mathlib
public import Definitions.Def_ModularCurve_LevelOneProlongationPair
public import Theorems.Thm_ModularCurve_frickeInvolutionBar_coeffEmb_qExpand
public import Theorems.Thm_ModularCurve_exists_isFrickeAutFull_of_neZero
public import Theorems.Thm_ModularCurve_frickeInvolutionBar_frickeInvolutionBar
public import Theorems.Thm_ModularCurve_ord_cuspInftyBar_coeffEmb_jq
public import Theorems.Thm_ModularCurve_ord_cuspInftyBar_coeffEmb_qExpand
public import Theorems.Thm_ModularCurve_eq_cuspInftyBar_or_eq_cuspZeroBar_of_ord_jFun_neg
public import Theorems.Thm_ModularCurve_eq_cuspInftyBar_or_eq_cuspZeroBar
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_PlaceSpecialization_jFun_add_C_mul_jqFun_sub_algebraMap_ne_zero
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt
attribute [-simp] ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

section
open AlgebraicCurve

set_option autoImplicit false

namespace GaussPencil
namespace B6

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)

theorem min_ord_le_ord_add {f g : F} (hf : f ≠ 0) (hg : g ≠ 0) (hfg : f + g ≠ 0) :
    min (v.ord f) (v.ord g) ≤ v.ord (f + g) := by
  have h := Valuation.map_add (v.adicValuation) f g
  change min (-(WithZero.log (v.adicValuation f))) (-(WithZero.log (v.adicValuation g)))
    ≤ -(WithZero.log (v.adicValuation (f + g)))
  rcases le_max_iff.mp h with h' | h'
  · have h2 := (WithZero.log_le_log (v.adicValuation_ne_zero hfg) (v.adicValuation_ne_zero hf)).mpr h'
    exact (min_le_left _ _).trans (neg_le_neg h2)
  · have h2 := (WithZero.log_le_log (v.adicValuation_ne_zero hfg) (v.adicValuation_ne_zero hg)).mpr h'
    exact (min_le_right _ _).trans (neg_le_neg h2)

theorem ord_neg' (f : F) : v.ord (-f) = v.ord f := by
  change -(WithZero.log (v.adicValuation (-f))) = -(WithZero.log (v.adicValuation f))
  rw [Valuation.map_neg]

theorem ord_algebraMap_eq_zero {c : K} (hc : c ≠ 0) : v.ord (algebraMap K F c) = 0 := by
  have hu : IsUnit (⟨algebraMap K F c, v.algebraMap_mem' c⟩ : v.toValuationSubring) :=
    isUnit_iff_exists_inv.mpr ⟨⟨algebraMap K F c⁻¹, v.algebraMap_mem' _⟩, Subtype.ext (by
      show algebraMap K F c * algebraMap K F c⁻¹ = 1
      rw [← map_mul, mul_inv_cancel₀ hc, map_one])⟩
  obtain ⟨u, hu⟩ := hu
  have h := v.ord_coe_unit u
  rwa [hu] at h

end GaussPencil.B6

end

section
open AlgebraicCurve

namespace GaussPencil
namespace Mu

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)

theorem ord_add_eq_of_lt {f g : F} (hf : f ≠ 0) (hg : g ≠ 0) (h : v.ord f < v.ord g) :
    v.ord (f + g) = v.ord f := by
  have hfg : f + g ≠ 0 := by
    intro h0
    have : g = -f := (neg_eq_of_add_eq_zero_right h0).symm
    rw [this, GaussPencil.B6.ord_neg'] at h
    exact lt_irrefl _ h
  apply le_antisymm
  · by_contra hlt
    rw [not_le] at hlt
    have h1 : min (v.ord (f + g)) (v.ord (-g)) ≤ v.ord (f + g + -g) :=
      GaussPencil.B6.min_ord_le_ord_add v hfg (neg_ne_zero.mpr hg) (by rw [add_neg_cancel_right]; exact hf)
    rw [add_neg_cancel_right, GaussPencil.B6.ord_neg'] at h1
    rcases min_le_iff.mp h1 with h2 | h2
    · exact lt_irrefl _ (lt_of_lt_of_le hlt h2)
    · exact lt_irrefl _ (lt_of_lt_of_le h h2)
  · have h1 := GaussPencil.B6.min_ord_le_ord_add v hf hg hfg
    rwa [min_eq_left h.le] at h1

theorem ne_zero_of_ord_ne_zero {f : F} (h : v.ord f ≠ 0) : f ≠ 0 := by
  rintro rfl; exact h (Place.ord_zero v)

end GaussPencil.Mu

end

p2m_open "AlgebraicCurve IsLocalRing ModularCurve P2MW.S_ModularCurve_PlaceSpecialization_jFun_add_C_mul_jqFun_sub_algebraMap_ne_zero.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "PlaceSpecialization.jFun PlaceSpecialization.jqFun modularFunctionFieldBar qExpand qExpand_one_apply jq jqd_mem_full coeffEmb coeffEmb_mem_laurentBaseChange PlaceSpecialization frickeInvolutionBar cuspZeroBar isFrickeAutFull_frickeInvolutionFull cuspInftyBar frickeInvolutionBar_coeffEmb_qExpand exists_isFrickeAutFull_of_neZero frickeInvolutionBar_frickeInvolutionBar ord_cuspInftyBar_coeffEmb_jq ord_cuspInftyBar_coeffEmb_qExpand eq_cuspInftyBar_or_eq_cuspZeroBar_of_ord_jFun_neg"
namespace PlaceSpecialization
p2m_export "ModularCurve.PlaceSpecialization" "jFun jqFun"
p2m_open "ModularCurve.PlaceSpecialization ModularCurve"

section PencilLine

variable {q : ℕ} [Fact q.Prime]

theorem frickeInvolutionBar_jFun'' :
    frickeInvolutionBar (1 * q) (jFun (q := q)) = jqFun (q := q) := by
  have h := frickeInvolutionBar_coeffEmb_qExpand (1 * q)
    (isFrickeAutFull_frickeInvolutionFull _ (exists_isFrickeAutFull_of_neZero (1 * q))) 1 (1 * q) (one_mul _)
  have e : (⟨coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ 1 jq),
      coeffEmb_mem_laurentBaseChange (AlgebraicClosure ℚ) (jqd_mem_full (1 * q) (Dvd.intro (1 * q) (one_mul _)))⟩
        : modularFunctionFieldBar (1 * q)) = jFun (q := q) :=
    Subtype.ext (show coeffEmb (AlgebraicClosure ℚ) (qExpand ℚ 1 jq) = coeffEmb (AlgebraicClosure ℚ) jq from
      congrArg (coeffEmb (AlgebraicClosure ℚ)) (qExpand_one_apply jq))
  rw [e] at h
  exact h

theorem frickeInvolutionBar_jqFun'' :
    frickeInvolutionBar (1 * q) (jqFun (q := q)) = jFun (q := q) :=
  frickeInvolutionBar_coeffEmb_qExpand (1 * q)
      (isFrickeAutFull_frickeInvolutionFull _ (exists_isFrickeAutFull_of_neZero (1 * q))) (1 * q) 1 (mul_one _)
    |>.trans (Subtype.ext (congrArg (fun x => coeffEmb (AlgebraicClosure ℚ) x) (qExpand_one_apply jq)))

noncomputable abbrev gLine (c : AlgebraicClosure ℚ) : ↥(modularFunctionFieldBar (1 * q)) :=
  jFun (q := q) + algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)) c * jqFun (q := q)

theorem ord_cuspInftyBar_jFun : (cuspInftyBar (1 * q)).ord (jFun (q := q)) = -1 :=
  ModularCurve.ord_cuspInftyBar_coeffEmb_jq (1 * q)

theorem ord_cuspInftyBar_jqFun : (cuspInftyBar (1 * q)).ord (jqFun (q := q)) = -(q : ℤ) := by
  have h := ModularCurve.ord_cuspInftyBar_coeffEmb_qExpand (1 * q) (1 * q) (dvd_refl _)
  refine h.trans ?_
  push_cast
  ring

theorem ord_cuspZeroBar_eq (f : modularFunctionFieldBar (1 * q)) :
    (cuspZeroBar (1 * q)).ord f = (cuspInftyBar (1 * q)).ord (frickeInvolutionBar (1 * q) f) := by
  conv_lhs => rw [← ModularCurve.frickeInvolutionBar_frickeInvolutionBar (1 * q) f]
  exact Place.ord_smul (frickeInvolutionBar (1 * q)) (cuspInftyBar (1 * q)) (frickeInvolutionBar (1 * q) f)

theorem ord_cuspZeroBar_jFun : (cuspZeroBar (1 * q)).ord (jFun (q := q)) = -(q : ℤ) := by
  rw [ord_cuspZeroBar_eq, frickeInvolutionBar_jFun'']; exact ord_cuspInftyBar_jqFun

theorem ord_cuspZeroBar_jqFun : (cuspZeroBar (1 * q)).ord (jqFun (q := q)) = -1 := by
  rw [ord_cuspZeroBar_eq, frickeInvolutionBar_jqFun'']; exact ord_cuspInftyBar_jFun

theorem jFun_ne_zero : jFun (q := q) ≠ 0 :=
  GaussPencil.Mu.ne_zero_of_ord_ne_zero (cuspInftyBar (1 * q)) (by rw [ord_cuspInftyBar_jFun]; norm_num)

theorem jqFun_ne_zero : jqFun (q := q) ≠ 0 :=
  GaussPencil.Mu.ne_zero_of_ord_ne_zero (cuspZeroBar (1 * q)) (by rw [ord_cuspZeroBar_jqFun]; norm_num)

variable (c : AlgebraicClosure ℚ) (hc0 : c ≠ 0)

include hc0 in
theorem algebraMap_mul_jqFun_ne_zero :
    algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)) c * jqFun (q := q) ≠ 0 :=
  mul_ne_zero ((_root_.map_ne_zero _).mpr hc0) jqFun_ne_zero

include hc0 in
theorem ord_algebraMap_mul_jqFun (W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q))) :
    W.ord (algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)) c * jqFun (q := q))
      = W.ord (jqFun (q := q)) := by
  have hc : algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)) c ≠ 0 :=
    (_root_.map_ne_zero _).mpr hc0
  rw [W.ord_mul hc jqFun_ne_zero, GaussPencil.B6.ord_algebraMap_eq_zero W hc0, zero_add]

include hc0 in
theorem ord_cuspZeroBar_gLine : (cuspZeroBar (1 * q)).ord (gLine (q := q) c) = -(q : ℤ) := by
  have hq : (1 : ℤ) < q := by exact_mod_cast (Fact.out : q.Prime).one_lt
  rw [gLine, GaussPencil.Mu.ord_add_eq_of_lt _ jFun_ne_zero (algebraMap_mul_jqFun_ne_zero c hc0),
    ord_cuspZeroBar_jFun]
  rw [ord_algebraMap_mul_jqFun c hc0, ord_cuspZeroBar_jqFun, ord_cuspZeroBar_jFun]
  omega

theorem ord_sub_algebraMap_of_ord_neg (W : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)))
    {f : modularFunctionFieldBar (1 * q)} (hf : W.ord f < 0) (a : AlgebraicClosure ℚ) :
    W.ord (f - algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)) a) = W.ord f := by
  by_cases ha : a = 0
  · rw [ha, map_zero, sub_zero]
  have hf0 : f ≠ 0 := GaussPencil.Mu.ne_zero_of_ord_ne_zero W hf.ne
  rw [sub_eq_add_neg, GaussPencil.Mu.ord_add_eq_of_lt W hf0 (neg_ne_zero.mpr ((_root_.map_ne_zero _).mpr ha))]
  rw [GaussPencil.B6.ord_neg', GaussPencil.B6.ord_algebraMap_eq_zero W ha]; exact hf

theorem gLine_sub_algebraMap_ne_zero (c a : AlgebraicClosure ℚ) :
    gLine (q := q) c - algebraMap (AlgebraicClosure ℚ) (modularFunctionFieldBar (1 * q)) a ≠ 0 := by
  have hqneg : -(q : ℤ) < 0 := neg_lt_zero.mpr (by exact_mod_cast (Fact.out : q.Prime).pos)
  by_cases hc : c = 0
  · refine GaussPencil.Mu.ne_zero_of_ord_ne_zero (cuspInftyBar (1 * q)) ?_
    have hj : (cuspInftyBar (1 * q)).ord (gLine (q := q) c) = -1 := by
      rw [gLine, hc, map_zero, zero_mul, add_zero]; exact ord_cuspInftyBar_jFun
    rw [ord_sub_algebraMap_of_ord_neg _ (by rw [hj]; norm_num), hj]
    norm_num
  · refine GaussPencil.Mu.ne_zero_of_ord_ne_zero (cuspZeroBar (1 * q)) ?_
    rw [ord_sub_algebraMap_of_ord_neg _ (by rw [ord_cuspZeroBar_gLine c hc]; exact hqneg), ord_cuspZeroBar_gLine c hc]
    exact hqneg.ne

end PencilLine

end ModularCurve.PlaceSpecialization

open _root_.ModularCurve.PlaceSpecialization _root_.P2MW.S_ModularCurve_PlaceSpecialization_jFun_add_C_mul_jqFun_sub_algebraMap_ne_zero.ModularCurve.PlaceSpecialization in
theorem solution
    {q : ℕ} [Fact q.Prime] (c a : AlgebraicClosure ℚ) :
    PlaceSpecialization.jFun (q := q)
        + algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) c * PlaceSpecialization.jqFun (q := q)
        - algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (1 * q)) a ≠ 0 :=
  gLine_sub_algebraMap_ne_zero c a
