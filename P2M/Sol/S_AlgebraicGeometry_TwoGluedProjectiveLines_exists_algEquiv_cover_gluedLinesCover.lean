module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_TwoChartCechSectionsOf
public import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_AlgebraicCurve_RatFuncPlaces
public import Definitions.Def_AlgebraicCurve_RatFuncPlaceInfty
public import Definitions.Def_TwoChartCech_GluedLines
public import Theorems.Thm_AlgebraicCurve_CurveModel_range_sections_eq_map_eval2_polyPart_invPolyPart_of_coe_eq_compl
public import Theorems.Thm_AlgebraicGeometry_IsClosedImmersion_app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_TwoGluedProjectiveLines_exists_algEquiv_cover_gluedLinesCover

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_TwoGluedProjectiveLines_exists_algEquiv_cover_gluedLinesCover.AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicGeometry_TwoGluedProjectiveLines_exists_algEquiv_cover_gluedLinesCover.AlgebraicCurve"

universe u

section eng15_NT
open Opposite

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "baseToFunctionField CurveModel Place Place.ofHeightOneSpectrum Place.ofHeightOneSpectrum_toValuationSubring Place.mem_iff_adicValuation_le_one Place.mem_maximalIdeal_iff_adicValuation_lt_one Place.isEquiv_adicValuation_ofHeightOneSpectrum RationalFunctionField.placeOfPoint RationalFunctionField.placeOfPoint_eq_ofHeightOneSpectrum RationalFunctionField.placeOfPoint_injective RationalFunctionField.placeInfty RationalFunctionField.placeInfty_toValuationSubring CurveModel.range_sections_eq_map_eval2_polyPart_invPolyPart_of_coe_eq_compl"
p2m_open "AlgebraicCurve"

namespace RationalFunctionField
p2m_export "AlgebraicCurve.RationalFunctionField" "heightOneSpectrumOfIrreducible heightOneSpectrumOfIrreducible_asIdeal placeOfPoint placeOfPoint_eq_ofHeightOneSpectrum placeOfPoint_injective placeInfty placeInfty_toValuationSubring"
p2m_open "AlgebraicCurve.RationalFunctionField"

p2m_open "Polynomial AlgebraicGeometry.Polynomial IsDedekindDomain"

variable (k : Type u) [Field k]

theorem eval_denom_ne_zero_of_mem_placeOfPoint (c : k) (f : RatFunc k)
    (hf : f ∈ (placeOfPoint k c).toValuationSubring) : f.denom.eval c ≠ 0 := by
  set w := heightOneSpectrumOfIrreducible k (irreducible_X_sub_C c) with hw
  have hfval : w.valuation (RatFunc k) f ≤ 1 :=
    (Place.isEquiv_adicValuation_ofHeightOneSpectrum (K := k) (F := RatFunc k) w).le_one_iff_le_one.mpr
      ((Place.mem_iff_adicValuation_le_one _).mp hf)
  have hden_ne : algebraMap k[X] (RatFunc k) f.denom ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr f.denom_ne_zero
  have hmul : f * algebraMap k[X] (RatFunc k) f.denom = algebraMap k[X] (RatFunc k) f.num :=
    ((div_eq_iff hden_ne).mp f.num_div_denom).symm
  have hden : f.denom ∉ w.asIdeal := by
    intro hd
    have hnum : f.num ∉ w.asIdeal := by
      intro hn
      refine w.isPrime.ne_top ((Ideal.eq_top_iff_one _).mpr ?_)
      obtain ⟨a, b, hab⟩ := RatFunc.isCoprime_num_denom f
      exact hab ▸ Ideal.add_mem _ (Ideal.mul_mem_left _ _ hn) (Ideal.mul_mem_left _ _ hd)
    have h1 : w.valuation (RatFunc k) (algebraMap k[X] (RatFunc k) f.num) = 1 :=
      (HeightOneSpectrum.valuation_eq_one_iff_notMem w).mpr hnum
    refine absurd h1 (ne_of_lt ?_)
    calc w.valuation (RatFunc k) (algebraMap k[X] (RatFunc k) f.num)
        = w.valuation (RatFunc k) f * w.valuation (RatFunc k) (algebraMap k[X] (RatFunc k) f.denom) := by
          rw [← map_mul, hmul]
      _ ≤ w.valuation (RatFunc k) (algebraMap k[X] (RatFunc k) f.denom) := mul_le_of_le_one_left' hfval
      _ < 1 := (HeightOneSpectrum.valuation_lt_one_iff_mem w f.denom).mpr hd
  intro h0
  apply hden
  rw [heightOneSpectrumOfIrreducible_asIdeal, Ideal.mem_span_singleton]
  exact dvd_iff_isRoot.mpr h0

theorem sub_C_eval_mem_nonunits_placeOfPoint (c : k) (f : RatFunc k)
    (hf : f ∈ (placeOfPoint k c).toValuationSubring) :
    f - RatFunc.C (RatFunc.eval (RingHom.id k) c f) ∈
      (placeOfPoint k c).toValuationSubring.nonunits := by
  set w := heightOneSpectrumOfIrreducible k (irreducible_X_sub_C c) with hw
  have hden0 := eval_denom_ne_zero_of_mem_placeOfPoint k c f hf
  set e : k := RatFunc.eval (RingHom.id k) c f with he

  set r : k[X] := f.num - Polynomial.C e * f.denom with hr
  have hden_ne : algebraMap k[X] (RatFunc k) f.denom ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).mpr f.denom_ne_zero
  have hfr : f - RatFunc.C e = algebraMap k[X] (RatFunc k) r / algebraMap k[X] (RatFunc k) f.denom := by
    rw [eq_div_iff hden_ne, sub_mul, hr, map_sub, map_mul]
    congr 1
    exact ((div_eq_iff hden_ne).mp f.num_div_denom).symm
  have hre : r.eval c = 0 := by
    have : e = f.num.eval c / f.denom.eval c := by
      rw [he, RatFunc.eval, Polynomial.eval₂_id, Polynomial.eval₂_id]
    rw [hr, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C, this, div_mul_cancel₀ _ hden0,
      sub_self]
  have hrmem : r ∈ w.asIdeal := by
    rw [heightOneSpectrumOfIrreducible_asIdeal, Ideal.mem_span_singleton]
    exact dvd_iff_isRoot.mpr hre
  have hden : f.denom ∉ w.asIdeal := by
    intro hd; apply hden0
    rw [heightOneSpectrumOfIrreducible_asIdeal, Ideal.mem_span_singleton] at hd
    exact dvd_iff_isRoot.mp hd

  have hlt : w.valuation (RatFunc k) (f - RatFunc.C e) < 1 := by
    rw [hfr, map_div₀, (HeightOneSpectrum.valuation_eq_one_iff_notMem w).mpr hden, div_one]
    exact (HeightOneSpectrum.valuation_lt_one_iff_mem w r).mpr hrmem

  have hmem : f - RatFunc.C e ∈ (placeOfPoint k c).toValuationSubring :=
    (Place.mem_iff_adicValuation_le_one _).mpr
      ((Place.isEquiv_adicValuation_ofHeightOneSpectrum (K := k) (F := RatFunc k) w).le_one_iff_le_one.mp
        hlt.le)
  have hlt' : (placeOfPoint k c).adicValuation (f - RatFunc.C e) < 1 :=
    (Place.isEquiv_adicValuation_ofHeightOneSpectrum (K := k) (F := RatFunc k) w).lt_one_iff_lt_one.mp hlt
  have := (Place.mem_maximalIdeal_iff_adicValuation_lt_one (placeOfPoint k c) ⟨_, hmem⟩).mpr hlt'
  exact (ValuationSubring.coe_mem_nonunits_iff (a := ⟨_, hmem⟩)).mpr this

end RationalFunctionField

end AlgebraicCurve

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "baseToFunctionField CurveModel Place Place.ofHeightOneSpectrum Place.ofHeightOneSpectrum_toValuationSubring Place.mem_iff_adicValuation_le_one Place.mem_maximalIdeal_iff_adicValuation_lt_one Place.isEquiv_adicValuation_ofHeightOneSpectrum RationalFunctionField.placeOfPoint RationalFunctionField.placeOfPoint_eq_ofHeightOneSpectrum RationalFunctionField.placeOfPoint_injective RationalFunctionField.placeInfty RationalFunctionField.placeInfty_toValuationSubring CurveModel.range_sections_eq_map_eval2_polyPart_invPolyPart_of_coe_eq_compl"
namespace CurveModel
p2m_export "AlgebraicCurve.CurveModel" "placeEquiv placeEquiv_apply placeOfPoint mk.injEq toBase C range_stalk_eq ffEquiv ffEquiv_algebraMap smooth mk range_sections_eq_map_eval2_polyPart_invPolyPart_of_coe_eq_compl"
p2m_open "AlgebraicCurve.CurveModel AlgebraicCurve"

variable {k : Type u} [Field k] {L : Type u} [Field L] [Algebra k L] (M : CurveModel k L)

private noncomputable def _root_.AlgebraicCurve.CurveModel.stalkToFF (P : closedPoints M.C) : M.C.presheaf.stalk P.1 →+* L :=
  (M.ffEquiv.symm : M.C.functionField ≃+* L).toRingHom.comp
    (algebraMap (M.C.presheaf.stalk P.1) M.C.functionField)

p2m_export "AlgebraicCurve.CurveModel" "stalkToFF"
private theorem _root_.AlgebraicCurve.CurveModel.stalkToFF_injective (P : closedPoints M.C) : Function.Injective (M.stalkToFF P) :=
  M.ffEquiv.symm.injective.comp (IsFractionRing.injective (M.C.presheaf.stalk P.1) M.C.functionField)

p2m_export "AlgebraicCurve.CurveModel" "stalkToFF_injective"
theorem range_stalkToFF (P : closedPoints M.C) :
    (M.stalkToFF P).range = (M.placeOfPoint P).toValuationSubring.toSubring :=
  M.range_stalk_eq P

private theorem _root_.AlgebraicCurve.CurveModel.stalkToFF_mem (P : closedPoints M.C) (s : M.C.presheaf.stalk P.1) :
    M.stalkToFF P s ∈ (M.placeOfPoint P).toValuationSubring := by
  have : M.stalkToFF P s ∈ (M.stalkToFF P).range := ⟨s, rfl⟩
  rw [range_stalkToFF] at this
  exact this

p2m_export "AlgebraicCurve.CurveModel" "stalkToFF_mem"

theorem isUnit_iff_isUnit_stalkToFF (P : closedPoints M.C) (s : M.C.presheaf.stalk P.1) :
    IsUnit s ↔ IsUnit (⟨M.stalkToFF P s, M.stalkToFF_mem P s⟩ : (M.placeOfPoint P).toValuationSubring) := by
  constructor
  · rintro ⟨u, rfl⟩
    refine ⟨⟨⟨M.stalkToFF P u, M.stalkToFF_mem P u⟩, ⟨M.stalkToFF P ↑u⁻¹, M.stalkToFF_mem P _⟩, ?_, ?_⟩, rfl⟩
    · ext
      show M.stalkToFF P u * M.stalkToFF P ↑u⁻¹ = 1
      rw [← map_mul, Units.mul_inv, map_one]
    · ext
      show M.stalkToFF P ↑u⁻¹ * M.stalkToFF P u = 1
      rw [← map_mul, Units.inv_mul, map_one]
  · rintro ⟨u, hu⟩

    have hinv : ((u⁻¹ : ((M.placeOfPoint P).toValuationSubring)ˣ) : (M.placeOfPoint P).toValuationSubring).1 ∈
        (M.stalkToFF P).range := by
      rw [range_stalkToFF]; exact ((u⁻¹ : ((M.placeOfPoint P).toValuationSubring)ˣ) : (M.placeOfPoint P).toValuationSubring).2
    obtain ⟨t, ht⟩ := hinv
    have hst : M.stalkToFF P (s * t) = 1 := by
      rw [map_mul, ht]
      have := congrArg (fun z : (M.placeOfPoint P).toValuationSubring => (z : L)) u.mul_inv
      rw [hu] at this
      exact this
    have hst' : s * t = 1 := M.stalkToFF_injective P (by rw [hst, map_one])
    exact IsUnit.of_mul_eq_one _ hst'

theorem mem_maximalIdeal_iff (P : closedPoints M.C) (s : M.C.presheaf.stalk P.1) :
    s ∈ IsLocalRing.maximalIdeal (M.C.presheaf.stalk P.1) ↔
      M.stalkToFF P s ∈ (M.placeOfPoint P).toValuationSubring.nonunits := by
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, isUnit_iff_isUnit_stalkToFF]
  exact ((ValuationSubring.coe_mem_nonunits_iff (a := ⟨_, M.stalkToFF_mem P s⟩)).trans
    ((IsLocalRing.mem_maximalIdeal _).trans mem_nonunits_iff)).symm

private theorem _root_.AlgebraicCurve.CurveModel.stalkToFF_germ (P : closedPoints M.C) (W : M.C.Opens) [Nonempty W] (hP : P.1 ∈ W) (g : Γ(M.C, W)) :
    M.stalkToFF P (M.C.presheaf.germ W P.1 hP g) =
      ((M.ffEquiv.symm : M.C.functionField ≃+* L).toRingHom.comp (algebraMap Γ(M.C, W) M.C.functionField)) g := by
  show M.ffEquiv.symm (algebraMap (M.C.presheaf.stalk P.1) M.C.functionField (M.C.presheaf.germ W P.1 hP g)) =
    M.ffEquiv.symm (algebraMap Γ(M.C, W) M.C.functionField g)
  congr 1
  have := (IsScalarTower.algebraMap_apply Γ(M.C, W) (M.C.presheaf.stalk (⟨P.1, hP⟩ : W).1) M.C.functionField g)
  exact this.symm

p2m_export "AlgebraicCurve.CurveModel" "stalkToFF_germ"

theorem stalkToFF_germ_algebraMap (P : closedPoints M.C) (W : M.C.Opens) (hP : P.1 ∈ W) (a : k) :
    letI := Scheme.TwoAffineOpenCover.algebraOfHom M.toBase W
    M.stalkToFF P (M.C.presheaf.germ W P.1 hP (algebraMap k Γ(M.C, W) a)) = algebraMap k L a := by
  letI := Scheme.TwoAffineOpenCover.algebraOfHom M.toBase W
  apply M.ffEquiv.injective
  rw [M.ffEquiv_algebraMap]
  show M.ffEquiv (M.ffEquiv.symm _) = _
  rw [RingEquiv.apply_symm_apply, Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom]

  rw [Scheme.Hom.appLE, CommRingCat.comp_apply, TopCat.Presheaf.germ_res_apply, RingHom.algebraMap_toAlgebra]
  show (M.C.presheaf.germ ⊤ P.1 trivial ≫ M.C.presheaf.stalkSpecializes _) _ = _
  rw [TopCat.Presheaf.germ_stalkSpecializes]
  rfl

private theorem _root_.AlgebraicCurve.CurveModel.evaluation_eq_evaluation_algebraMap_of_sub_mem_nonunits (P : closedPoints M.C) (W : M.C.Opens) [Nonempty W]
    (hP : P.1 ∈ W) (g : Γ(M.C, W)) (e : k)
    (he : ((M.ffEquiv.symm : M.C.functionField ≃+* L).toRingHom.comp (algebraMap Γ(M.C, W) M.C.functionField)) g
        - algebraMap k L e ∈ (M.placeOfPoint P).toValuationSubring.nonunits) :
    letI := Scheme.TwoAffineOpenCover.algebraOfHom M.toBase W
    M.C.evaluation W P.1 hP g = M.C.evaluation W P.1 hP (algebraMap k Γ(M.C, W) e) := by
  letI := Scheme.TwoAffineOpenCover.algebraOfHom M.toBase W
  show M.C.residue P.1 (M.C.presheaf.germ W P.1 hP g) = M.C.residue P.1 (M.C.presheaf.germ W P.1 hP _)
  apply (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr
  rw [mem_maximalIdeal_iff, map_sub, stalkToFF_germ, stalkToFF_germ_algebraMap]
  exact he

p2m_export "AlgebraicCurve.CurveModel" "evaluation_eq_evaluation_algebraMap_of_sub_mem_nonunits"
end AlgebraicCurve.CurveModel

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "baseToFunctionField CurveModel Place Place.ofHeightOneSpectrum Place.ofHeightOneSpectrum_toValuationSubring Place.mem_iff_adicValuation_le_one Place.mem_maximalIdeal_iff_adicValuation_lt_one Place.isEquiv_adicValuation_ofHeightOneSpectrum RationalFunctionField.placeOfPoint RationalFunctionField.placeOfPoint_eq_ofHeightOneSpectrum RationalFunctionField.placeOfPoint_injective RationalFunctionField.placeInfty RationalFunctionField.placeInfty_toValuationSubring CurveModel.range_sections_eq_map_eval2_polyPart_invPolyPart_of_coe_eq_compl"
namespace CurveModel
p2m_export "AlgebraicCurve.CurveModel" "placeEquiv placeEquiv_apply placeOfPoint mk.injEq toBase C range_stalk_eq ffEquiv ffEquiv_algebraMap smooth mk range_sections_eq_map_eval2_polyPart_invPolyPart_of_coe_eq_compl"
p2m_open "AlgebraicCurve.CurveModel AlgebraicCurve"

private theorem _root_.AlgebraicCurve.CurveModel.evaluation_eq_evaluation_algebraMap_eval {k : Type u} [Field k] (M : CurveModel k (RatFunc k))
    (W : M.C.Opens) [Nonempty W] (c : k)
    (hP : (M.placeEquiv.symm (RationalFunctionField.placeOfPoint k c)).1 ∈ W) (g : Γ(M.C, W)) :
    letI := Scheme.TwoAffineOpenCover.algebraOfHom M.toBase W
    M.C.evaluation W _ hP g =
      M.C.evaluation W _ hP (algebraMap k Γ(M.C, W)
        (RatFunc.eval (RingHom.id k) c
          (((M.ffEquiv.symm : M.C.functionField ≃+* RatFunc k).toRingHom.comp
            (algebraMap Γ(M.C, W) M.C.functionField)) g))) := by
  set P := M.placeEquiv.symm (RationalFunctionField.placeOfPoint k c) with hPdef
  have hv : M.placeOfPoint P = RationalFunctionField.placeOfPoint k c := by
    rw [← placeEquiv_apply, hPdef, Equiv.apply_symm_apply]
  apply M.evaluation_eq_evaluation_algebraMap_of_sub_mem_nonunits P W hP g
  rw [hv]
  have hf : ((M.ffEquiv.symm : M.C.functionField ≃+* RatFunc k).toRingHom.comp
      (algebraMap Γ(M.C, W) M.C.functionField)) g ∈ (RationalFunctionField.placeOfPoint k c).toValuationSubring := by
    rw [← hv, ← M.stalkToFF_germ P W hP g]
    exact M.stalkToFF_mem P _
  exact RationalFunctionField.sub_C_eval_mem_nonunits_placeOfPoint k c _ hf

p2m_export "AlgebraicCurve.CurveModel" "evaluation_eq_evaluation_algebraMap_eval"
end AlgebraicCurve.CurveModel

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom.congr_app Scheme.evaluation_naturality_apply basicOpen_eq_bot_iff Scheme.Hom Scheme.Hom.appLE_comp_appLE Scheme.Hom.appLE_map'_assoc Spec Scheme Scheme.Hom.naturality IsClosedImmersion IsReduced Scheme.Hom.comp_app IsAffineOpen Scheme.Hom.app_eq_appLE Scheme.Hom.comp_preimage Scheme.Pullback.exists_preimage_pullback Scheme.Hom.appLE Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom IsClosedImmersion.app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen"
namespace TwoGluedProjectiveLines
p2m_open "AlgebraicGeometry"

open CategoryTheory.Limits

variable (k : Type u) [Field k]
    {X : Scheme.{u}} (x : X ⟶ Spec (.of k))
    (M₁ M₂ : CurveModel k (RatFunc k)) (i₁ : M₁.C ⟶ X) (i₂ : M₂.C ⟶ X)
    (hi₁ : i₁ ≫ x = M₁.toBase) (hi₂ : i₂ ≫ x = M₂.toBase)
    {s : ℕ} (a b : Fin s → kˣ)
    (hnode : ∀ i, i₁.base (M₁.placeEquiv.symm (RationalFunctionField.placeOfPoint k (a i : k))).1 =
      i₂.base (M₂.placeEquiv.symm (RationalFunctionField.placeOfPoint k (b i : k))).1)
    (hinter : ∀ (p : M₁.C) (q : M₂.C), i₁.base p = i₂.base q →
      ∃ i, p = (M₁.placeEquiv.symm (RationalFunctionField.placeOfPoint k (a i : k))).1 ∧
        q = (M₂.placeEquiv.symm (RationalFunctionField.placeOfPoint k (b i : k))).1)
    (htrans : IsReduced (pullback i₁ i₂))
    (U : X.Opens) [Nonempty (i₁ ⁻¹ᵁ U : M₁.C.Opens)] [Nonempty (i₂ ⁻¹ᵁ U : M₂.C.Opens)]
    (g₁ : Γ(M₁.C, i₁ ⁻¹ᵁ U)) (g₂ : Γ(M₂.C, i₂ ⁻¹ᵁ U))

end AlgebraicGeometry.TwoGluedProjectiveLines

end eng15_NT

section eng17_lemmas
p2m_open "Polynomial AlgebraicGeometry.Polynomial"
namespace AlgebraicGeometry p2m_export "AlgebraicGeometry" "Scheme.Hom.congr_app Scheme.evaluation_naturality_apply basicOpen_eq_bot_iff Scheme.Hom Scheme.Hom.appLE_comp_appLE Scheme.Hom.appLE_map'_assoc Spec Scheme Scheme.Hom.naturality IsClosedImmersion IsReduced Scheme.Hom.comp_app IsAffineOpen Scheme.Hom.app_eq_appLE Scheme.Hom.comp_preimage Scheme.Pullback.exists_preimage_pullback Scheme.Hom.appLE Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom IsClosedImmersion.app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen" namespace Scheme p2m_export "AlgebraicGeometry.Scheme" "Hom.congr_app evaluation_naturality_apply germToFunctionField Hom mk Hom.appLE_comp_appLE germToFunctionField_injective Γ Hom.appLE_map'_assoc basicOpen_eq_bot_iff_forall_evaluation_eq_zero functionField Hom.naturality residueField Hom.comp_app mk.injEq Opens residue Hom.app_eq_appLE Hom.comp_preimage Pullback.exists_preimage_pullback Hom.appLE ΓSpecIso evaluation Hom.appLE_eq_app TwoAffineOpenCover TwoAffineOpenCover.algebraOfHom TwoAffineOpenCover.algebraMap_algebraOfHom" namespace Hom p2m_export "AlgebraicGeometry.Scheme.Hom" "congr_app image appLE_comp_appLE app appLE_map'_assoc injective mk appTop naturality comp_app mk.injEq cover app_eq_appLE comp_preimage comp_apply appLE appLE_eq_app" end AlgebraicGeometry.Scheme.Hom
namespace RatFunc p2m_export "RatFunc" "isCoprime_num_denom algebraMap_X adicValuation_not_isEquiv_infty_valuation X eval_algebraMap X_ne_zero map algebraMap_C num denom eval num_div_denom C denom_ne_zero eval_C algebraMap_apply eval_mul denom_div_dvd denom_algebraMap" end RatFunc
end eng17_lemmas

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom.congr_app Scheme.evaluation_naturality_apply basicOpen_eq_bot_iff Scheme.Hom Scheme.Hom.appLE_comp_appLE Scheme.Hom.appLE_map'_assoc Spec Scheme Scheme.Hom.naturality IsClosedImmersion IsReduced Scheme.Hom.comp_app IsAffineOpen Scheme.Hom.app_eq_appLE Scheme.Hom.comp_preimage Scheme.Pullback.exists_preimage_pullback Scheme.Hom.appLE Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom IsClosedImmersion.app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen"
namespace TwoGluedProjectiveLines
namespace S1a
p2m_open "AlgebraicGeometry"

p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover"

variable {k : Type u} [Field k]

noncomputable def sec (M : CurveModel k (RatFunc k)) (W : M.C.Opens) [Nonempty W] :
    Γ(M.C, W) →+* RatFunc k :=
  (M.ffEquiv.symm : M.C.functionField ≃+* RatFunc k).toRingHom.comp (algebraMap Γ(M.C, W) M.C.functionField)

theorem sec_apply (M : CurveModel k (RatFunc k)) (W : M.C.Opens) [Nonempty W] (g : Γ(M.C, W)) :
    sec M W g = M.ffEquiv.symm (M.C.germToFunctionField W g) := rfl

theorem sec_algebraMap (M : CurveModel k (RatFunc k)) (W : M.C.Opens) [Nonempty W] (r : k) :
    sec M W ((algebraOfHom M.toBase W).algebraMap r) = algebraMap k (RatFunc k) r := by
  rw [algebraMap_algebraOfHom, sec_apply]
  have h1 : M.C.germToFunctionField W ((M.toBase.appLE ⊤ W le_top).hom ((Scheme.ΓSpecIso (.of k)).inv.hom r))
      = baseToFunctionField M.toBase r := by
    change ((M.toBase.appLE ⊤ W le_top) ≫ M.C.germToFunctionField W).hom _ = _
    rw [Scheme.Hom.appLE, Category.assoc]
    erw [TopCat.Presheaf.germ_res M.C.presheaf (homOfLE (le_top : W ≤ ⊤))]
    rfl
  rw [h1]
  apply M.ffEquiv.injective
  rw [RingEquiv.apply_symm_apply, ← M.ffEquiv_algebraMap]

end AlgebraicGeometry.TwoGluedProjectiveLines.S1a

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom.congr_app Scheme.evaluation_naturality_apply basicOpen_eq_bot_iff Scheme.Hom Scheme.Hom.appLE_comp_appLE Scheme.Hom.appLE_map'_assoc Spec Scheme Scheme.Hom.naturality IsClosedImmersion IsReduced Scheme.Hom.comp_app IsAffineOpen Scheme.Hom.app_eq_appLE Scheme.Hom.comp_preimage Scheme.Pullback.exists_preimage_pullback Scheme.Hom.appLE Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom IsClosedImmersion.app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen"
namespace TwoGluedProjectiveLines
namespace S1a
p2m_open "AlgebraicGeometry"

p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover"

variable {k : Type u} [Field k]

theorem app_algebraMap {X C : Scheme.{u}} (x : X ⟶ Spec (.of k)) (c : C ⟶ Spec (.of k)) (i : C ⟶ X)
    (hi : i ≫ x = c) (U : X.Opens) (r : k) :
    (i.app U).hom ((algebraOfHom x U).algebraMap r) = (algebraOfHom c (i ⁻¹ᵁ U)).algebraMap r := by
  rw [algebraMap_algebraOfHom, algebraMap_algebraOfHom]
  subst hi
  change (x.appLE ⊤ U le_top ≫ i.app U).hom _ = ((i ≫ x).appLE ⊤ (i ⁻¹ᵁ U) le_top).hom _
  rw [Scheme.Hom.app_eq_appLE i, Scheme.Hom.appLE_comp_appLE]

noncomputable def appAlgHom {X C : Scheme.{u}} (x : X ⟶ Spec (.of k)) (c : C ⟶ Spec (.of k)) (i : C ⟶ X)
    (hi : i ≫ x = c) (U : X.Opens) :
    letI := algebraOfHom x U; letI := algebraOfHom c (i ⁻¹ᵁ U)
    Γ(X, U) →ₐ[k] Γ(C, i ⁻¹ᵁ U) :=
  letI := algebraOfHom x U; letI := algebraOfHom c (i ⁻¹ᵁ U)
  { (i.app U).hom with commutes' := app_algebraMap x c i hi U }

noncomputable def secAlgHom (M : CurveModel k (RatFunc k)) (W : M.C.Opens) [Nonempty W] :
    letI := algebraOfHom M.toBase W
    Γ(M.C, W) →ₐ[k] RatFunc k :=
  letI := algebraOfHom M.toBase W
  { sec M W with commutes' := sec_algebraMap M W }

section J

variable {X : Scheme.{u}} (x : X ⟶ Spec (.of k))
  (M₁ M₂ : CurveModel k (RatFunc k)) (i₁ : M₁.C ⟶ X) (i₂ : M₂.C ⟶ X)
  (hi₁ : i₁ ≫ x = M₁.toBase) (hi₂ : i₂ ≫ x = M₂.toBase)

noncomputable def J (U : X.Opens) [Nonempty (i₁ ⁻¹ᵁ U : M₁.C.Opens)] [Nonempty (i₂ ⁻¹ᵁ U : M₂.C.Opens)] :
    letI := algebraOfHom x U
    Γ(X, U) →ₐ[k] RatFunc k × RatFunc k :=
  letI := algebraOfHom x U
  letI := algebraOfHom M₁.toBase (i₁ ⁻¹ᵁ U); letI := algebraOfHom M₂.toBase (i₂ ⁻¹ᵁ U)
  ((secAlgHom M₁ (i₁ ⁻¹ᵁ U)).comp (appAlgHom x M₁.toBase i₁ hi₁ U)).prod
    ((secAlgHom M₂ (i₂ ⁻¹ᵁ U)).comp (appAlgHom x M₂.toBase i₂ hi₂ U))

variable {x M₁ M₂ i₁ i₂}

end J

end AlgebraicGeometry.TwoGluedProjectiveLines.S1a

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom.congr_app Scheme.evaluation_naturality_apply basicOpen_eq_bot_iff Scheme.Hom Scheme.Hom.appLE_comp_appLE Scheme.Hom.appLE_map'_assoc Spec Scheme Scheme.Hom.naturality IsClosedImmersion IsReduced Scheme.Hom.comp_app IsAffineOpen Scheme.Hom.app_eq_appLE Scheme.Hom.comp_preimage Scheme.Pullback.exists_preimage_pullback Scheme.Hom.appLE Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom IsClosedImmersion.app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen"
namespace TwoGluedProjectiveLines
namespace S1a
p2m_open "AlgebraicGeometry"

p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover"

variable (k : Type u) [Field k]

private noncomputable def ιₐ : LaurentPolynomial k →ₐ[k] RatFunc k :=
  { LaurentPolynomial.eval₂ (algebraMap k (RatFunc k)) (Units.mk0 (RatFunc.X : RatFunc k) RatFunc.X_ne_zero) with
    commutes' := fun r => by
      change LaurentPolynomial.eval₂ _ _ (algebraMap k (LaurentPolynomial k) r) = _
      rw [LaurentPolynomial.algebraMap_apply, LaurentPolynomial.eval₂_C]; rfl }

private noncomputable def ιι : (LaurentPolynomial k × LaurentPolynomial k) →ₐ[k] (RatFunc k × RatFunc k) :=
  ((ιₐ k).comp (AlgHom.fst k _ _)).prod ((ιₐ k).comp (AlgHom.snd k _ _))

variable {k}

section places
variable (k)
variable (M : CurveModel k (RatFunc k)) in

noncomputable abbrev pt (v : Place k (RatFunc k)) : M.C := (M.placeEquiv.symm v).1

variable [DecidableEq (RatFunc k)]

variable (M : CurveModel k (RatFunc k))

end places

end AlgebraicGeometry.TwoGluedProjectiveLines.S1a

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom.congr_app Scheme.evaluation_naturality_apply basicOpen_eq_bot_iff Scheme.Hom Scheme.Hom.appLE_comp_appLE Scheme.Hom.appLE_map'_assoc Spec Scheme Scheme.Hom.naturality IsClosedImmersion IsReduced Scheme.Hom.comp_app IsAffineOpen Scheme.Hom.app_eq_appLE Scheme.Hom.comp_preimage Scheme.Pullback.exists_preimage_pullback Scheme.Hom.appLE Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom IsClosedImmersion.app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen"
namespace TwoGluedProjectiveLines
namespace S1a
p2m_open "AlgebraicGeometry"

p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover"

section range

variable {k : Type u} [Field k]
  {X : Scheme.{u}} {x : X ⟶ Spec (.of k)} [IsReduced X]
  {M₁ M₂ : CurveModel k (RatFunc k)} {i₁ : M₁.C ⟶ X} {i₂ : M₂.C ⟶ X}
  [IsClosedImmersion i₁] [IsClosedImmersion i₂]
  (hi₁ : i₁ ≫ x = M₁.toBase) (hi₂ : i₂ ≫ x = M₂.toBase)
  (hcover : Set.range i₁.base ∪ Set.range i₂.base = Set.univ)
  {s : ℕ} {a b : Fin s → kˣ}
  (hnode : ∀ i, i₁.base (M₁.placeEquiv.symm (RationalFunctionField.placeOfPoint k (a i : k))).1 =
    i₂.base (M₂.placeEquiv.symm (RationalFunctionField.placeOfPoint k (b i : k))).1)
  (hinter : ∀ (p : M₁.C) (q : M₂.C), i₁.base p = i₂.base q →
    ∃ i, p = (M₁.placeEquiv.symm (RationalFunctionField.placeOfPoint k (a i : k))).1 ∧
      q = (M₂.placeEquiv.symm (RationalFunctionField.placeOfPoint k (b i : k))).1)
  (htrans : IsReduced (pullback i₁ i₂))

end range

end AlgebraicGeometry.TwoGluedProjectiveLines.S1a

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom.congr_app Scheme.evaluation_naturality_apply basicOpen_eq_bot_iff Scheme.Hom Scheme.Hom.appLE_comp_appLE Scheme.Hom.appLE_map'_assoc Spec Scheme Scheme.Hom.naturality IsClosedImmersion IsReduced Scheme.Hom.comp_app IsAffineOpen Scheme.Hom.app_eq_appLE Scheme.Hom.comp_preimage Scheme.Pullback.exists_preimage_pullback Scheme.Hom.appLE Scheme.ΓSpecIso Scheme.Hom.appLE_eq_app Scheme.TwoAffineOpenCover Scheme.TwoAffineOpenCover.algebraOfHom Scheme.TwoAffineOpenCover.algebraMap_algebraOfHom IsClosedImmersion.app_injective_and_exists_of_app_pullback_eq_of_isAffineOpen"
namespace TwoGluedProjectiveLines
namespace S1a
p2m_open "AlgebraicGeometry"

p2m_open "AlgebraicGeometry.Scheme.TwoAffineOpenCover"

section model_sets
variable (k : Type u) [Field k] {s : ℕ} (a b : Fin s → kˣ)

end model_sets

end AlgebraicGeometry.TwoGluedProjectiveLines.S1a

open AlgebraicGeometry.TwoGluedProjectiveLines.S1a AlgebraicGeometry.Scheme.TwoAffineOpenCover

