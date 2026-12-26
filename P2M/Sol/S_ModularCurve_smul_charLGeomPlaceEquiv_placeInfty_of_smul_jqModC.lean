module
public import Definitions.Def_ModularCurve_SpecializeModuli
public import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
public import Definitions.Def_AlgebraicCurve_BaseChangeGalois
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_eq_ofHeightOneSpectrum_or_eq_placeInfty
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_eq_placeOfPoint_or_eq_placeInfty
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_ofHeightOneSpectrum_of_span
public import Theorems.Thm_AlgebraicCurve_RationalFunctionField_ord_placeInfty_algebraMap
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_smul_charLGeomPlaceEquiv_placeInfty_of_smul_jqModC
attribute [-instance] AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none

set_option autoImplicit false

noncomputable section

open Polynomial IsDedekindDomain

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place.ord_ofHeightOneSpectrum_ne_zero_iff Place.ord_congrRingEquiv Place Place.ofHeightOneSpectrum SemilinearAut SemilinearAut.baseAut SemilinearAut.smul_algebraMap SemilinearAut.ord_smul"
p2m_open "AlgebraicCurve"

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal placeOfPoint placeOfPoint_eq_ofHeightOneSpectrum placeInfty eq_ofHeightOneSpectrum_or_eq_placeInfty eq_placeOfPoint_or_eq_placeInfty ord_ofHeightOneSpectrum_of_span ord_placeInfty_algebraMap"
p2m_open "AlgebraicCurve.RationalFunctionField"

variable {K : Type*} [Field K]

theorem placeInfty_unique_of_ord_X_neg [DecidableEq (RatFunc K)] (v : Place K (RatFunc K))
    (hv : v.ord (RatFunc.X : RatFunc K) < 0) : v = placeInfty K := by
  rcases eq_ofHeightOneSpectrum_or_eq_placeInfty v with ⟨w, rfl⟩ | rfl
  · exfalso
    rw [← RatFunc.algebraMap_X] at hv
    by_cases hX : (X : K[X]) ∈ w.asIdeal
    · have hmax : (Ideal.span {X} : Ideal K[X]).IsMaximal :=
        PrincipalIdealRing.isMaximal_of_irreducible irreducible_X
      have heq : Ideal.span {X} = w.asIdeal :=
        hmax.eq_of_le w.isPrime.ne_top ((Ideal.span_singleton_le_iff_mem _).mpr hX)
      rw [ord_ofHeightOneSpectrum_of_span w X_ne_zero heq.symm] at hv
      norm_num at hv
    · have h0 : (Place.ofHeightOneSpectrum (K := K) (F := RatFunc K) w).ord
          (algebraMap K[X] (RatFunc K) X) = 0 := by
        by_contra h
        exact hX ((Place.ord_ofHeightOneSpectrum_ne_zero_iff (K := K) (F := RatFunc K) w
          X_ne_zero).mp h)
      rw [h0] at hv
      exact lt_irrefl 0 hv
  · rfl

end RationalFunctionField

end AlgebraicCurve

namespace ModularCurve
p2m_export "ModularCurve" "ratFuncEquivCharLOneC charLGeomPlaceEquiv charLGeomPlaceOfPoint jqModC modularFunctionFieldC jqModC_mem transcendental_jqModC"
p2m_open "ModularCurve"

p2m_open "AlgebraicCurve P2MW.S_ModularCurve_smul_charLGeomPlaceEquiv_placeInfty_of_smul_jqModC.AlgebraicCurve AlgebraicCurve.RationalFunctionField P2MW.S_ModularCurve_smul_charLGeomPlaceEquiv_placeInfty_of_smul_jqModC.AlgebraicCurve.RationalFunctionField"

variable {K : Type*} [Field K]

theorem ratFuncEquivCharLOneC_X :
    ratFuncEquivCharLOneC K (RatFunc.X : RatFunc K) = ⟨jqModC K, jqModC_mem K 1⟩ := by
  apply Subtype.ext
  change (((RatFunc.algEquivOfTranscendental (jqModC K) (transcendental_jqModC K))
      (RatFunc.X : RatFunc K) : IntermediateField.adjoin K {jqModC K}) : LaurentSeries K)
    = jqModC K
  exact RatFunc.algEquivOfTranscendental_X (jqModC K) (transcendental_jqModC K)

theorem ord_ratFuncEquivCharLOneC (v : Place K (modularFunctionFieldC K 1)) (f : RatFunc K) :
    v.ord (ratFuncEquivCharLOneC K f) = ((charLGeomPlaceEquiv K).symm v).ord f := by
  conv_lhs => rw [← (charLGeomPlaceEquiv K).apply_symm_apply v]
  exact Place.ord_congrRingEquiv (ratFuncEquivCharLOneC K).toRingEquiv
    (fun a => (ratFuncEquivCharLOneC K).commutes a) ((charLGeomPlaceEquiv K).symm v) f

theorem smul_charLGeomPlaceEquiv_placeInfty [DecidableEq (RatFunc K)]
    (g : SemilinearAut K (modularFunctionFieldC K 1))
    (hg : g • (⟨jqModC K, jqModC_mem K 1⟩ : modularFunctionFieldC K 1)
      = ⟨jqModC K, jqModC_mem K 1⟩) :
    g • charLGeomPlaceEquiv K (placeInfty K) = charLGeomPlaceEquiv K (placeInfty K) := by
  have h : (charLGeomPlaceEquiv K).symm (g • charLGeomPlaceEquiv K (placeInfty K))
      = placeInfty K := by
    apply placeInfty_unique_of_ord_X_neg
    rw [← ord_ratFuncEquivCharLOneC, ratFuncEquivCharLOneC_X, ← hg, SemilinearAut.ord_smul,
      ← ratFuncEquivCharLOneC_X, ord_ratFuncEquivCharLOneC, Equiv.symm_apply_apply,
      ← RatFunc.algebraMap_X, ord_placeInfty_algebraMap X_ne_zero, natDegree_X]
    norm_num
  calc g • charLGeomPlaceEquiv K (placeInfty K)
        = charLGeomPlaceEquiv K
            ((charLGeomPlaceEquiv K).symm (g • charLGeomPlaceEquiv K (placeInfty K))) :=
          ((charLGeomPlaceEquiv K).apply_symm_apply _).symm
    _ = charLGeomPlaceEquiv K (placeInfty K) := by rw [h]

end ModularCurve

end

open _root_.AlgebraicCurve _root_.P2MW.S_ModularCurve_smul_charLGeomPlaceEquiv_placeInfty_of_smul_jqModC.AlgebraicCurve _root_.AlgebraicCurve.RationalFunctionField _root_.P2MW.S_ModularCurve_smul_charLGeomPlaceEquiv_placeInfty_of_smul_jqModC.AlgebraicCurve.RationalFunctionField _root_.ModularCurve _root_.P2MW.S_ModularCurve_smul_charLGeomPlaceEquiv_placeInfty_of_smul_jqModC.ModularCurve in
theorem solution {K : Type*} [Field K]
    [DecidableEq (RatFunc K)] (g : SemilinearAut K (modularFunctionFieldC K 1))
    (hg : g • (⟨jqModC K, jqModC_mem K 1⟩ : modularFunctionFieldC K 1)
      = ⟨jqModC K, jqModC_mem K 1⟩) :
    g • charLGeomPlaceEquiv K (placeInfty K) = charLGeomPlaceEquiv K (placeInfty K) :=
  ModularCurve.smul_charLGeomPlaceEquiv_placeInfty g hg
