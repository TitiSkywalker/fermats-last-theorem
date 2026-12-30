module
public import Mathlib
public import Definitions.Def_ModularCurve_KatzLevelP
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_WeierstrassCurve_DivPolyMulFormulaCore
public import Theorems.Thm_WeierstrassCurve_ellipticNet_four
public import Theorems.Thm_WeierstrassCurve_ellipticNet_three
public import P2M.Sol.S_WeierstrassCurve_card_torsion_of_isAlgClosed
public import P2M.Sol.S_WeierstrassCurve_Affine_Point_nsmul_some_eq_zero_iff_eval_prePsi
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_indepElt_eq_zero_iff_mem_zmultiples
attribute [-instance] WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false

universe u

namespace ModularCurve
p2m_export "ModularCurve" "indepElt LevelPData IsLevelPStructure"
p2m_open "ModularCurve"

open WeierstrassCurve WeierstrassCurve.Affine Polynomial

section FieldDictionary

variable {F : Type u} [Field F] [DecidableEq F] {W : WeierstrassCurve F}

theorem nsmul_ne_zero_of_prime {p : ℕ} [Fact p.Prime] {P : W.toAffine.Point} (hP : p • P = 0)
    (hP0 : P ≠ 0) {a : ℕ} (ha1 : 1 ≤ a) (hap : a < p) : a • P ≠ 0 := by
  intro ha
  have hord : addOrderOf P = p := addOrderOf_eq_prime hP hP0
  have hdvd : p ∣ a := hord ▸ addOrderOf_dvd_of_nsmul_eq_zero ha
  exact absurd (Nat.le_of_dvd (by omega) hdvd) (by omega)

theorem lowTorsionFree_of_prime {p : ℕ} [Fact p.Prime] {x₀ y₀ : F}
    (h₀ : W.toAffine.Nonsingular x₀ y₀) (hP₀ : p • (Point.some x₀ y₀ h₀) = 0) {a : ℕ}
    (hap : a < p) : LowTorsionFree a h₀ :=
  fun k hk1 hka => nsmul_ne_zero_of_prime hP₀ (Point.some_ne_zero h₀) hk1 (lt_of_le_of_lt hka hap)

theorem exists_nsmul_eq_some_of_prime {p : ℕ} [Fact p.Prime] {x₀ y₀ : F}
    (h₀ : W.toAffine.Nonsingular x₀ y₀) (hP₀ : p • (Point.some x₀ y₀ h₀) = 0) {a : ℕ}
    (ha1 : 1 ≤ a) (hap : a < p) :
    (W.ΨSq a).eval x₀ ≠ 0 ∧ ∃ (xa ya : F) (ha : W.toAffine.Nonsingular xa ya),
      a • Point.some x₀ y₀ h₀ = Point.some xa ya ha ∧ xa * (W.ΨSq a).eval x₀ = (W.Φ a).eval x₀ := by
  obtain ⟨hΨ, hx⟩ := mfred_all h₀ a ha1 (lowTorsionFree_of_prime h₀ hP₀ hap)
  refine ⟨hΨ, ?_⟩
  have hne : a • Point.some x₀ y₀ h₀ ≠ 0 :=
    nsmul_ne_zero_of_prime hP₀ (Point.some_ne_zero h₀) ha1 hap
  rcases haP : a • Point.some x₀ y₀ h₀ with _ | ⟨xa, ya, ha⟩
  · exact absurd haP hne
  · refine ⟨xa, ya, ha, rfl, ?_⟩
    rw [haP, Point.xOrZero_some] at hx
    exact hx

theorem some_eq_or_eq_neg_of_x_eq {x y₁ y₂ : F} (h₁ : W.toAffine.Nonsingular x y₁)
    (h₂ : W.toAffine.Nonsingular x y₂) :
    Point.some x y₁ h₁ = Point.some x y₂ h₂ ∨ Point.some x y₁ h₁ = -Point.some x y₂ h₂ := by
  by_cases hy : y₁ = W.toAffine.negY x y₂
  · right
    rw [Point.neg_some]
    subst hy
    rfl
  · left
    have := Y_eq_of_Y_ne h₁.1 h₂.1 rfl hy
    subst this
    rfl

theorem mem_zmultiples_iff_of_prime {p : ℕ} [Fact p.Prime] {P₀ P : W.toAffine.Point}
    (hP₀ : p • P₀ = 0) (hP₀0 : P₀ ≠ 0) :
    P ∈ AddSubgroup.zmultiples P₀ ↔ ∃ n : ℕ, n < p ∧ n • P₀ = P := by
  have hord : addOrderOf P₀ = p := addOrderOf_eq_prime hP₀ hP₀0
  have hfin : IsOfFinAddOrder P₀ :=
    isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨p, (Fact.out : p.Prime).pos, hP₀⟩
  rw [← hfin.mem_multiples_iff_mem_zmultiples, AddSubmonoid.mem_multiples_iff]
  constructor
  · rintro ⟨n, rfl⟩
    refine ⟨n % p, Nat.mod_lt _ (Fact.out : p.Prime).pos, ?_⟩
    rw [← hord]
    exact mod_addOrderOf_nsmul P₀ n
  · rintro ⟨n, -, rfl⟩
    exact ⟨n, rfl⟩

theorem indepElt_eq_zero_iff_mem_zmultiples' {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) {x₀ y₀ x y : F}
    (h₀ : W.toAffine.Nonsingular x₀ y₀) (h : W.toAffine.Nonsingular x y)
    (hP₀ : p • (Point.some x₀ y₀ h₀) = 0) :
    indepElt W p x₀ x = 0 ↔ Point.some x y h ∈ AddSubgroup.zmultiples (Point.some x₀ y₀ h₀) := by
  have hp := (Fact.out : p.Prime)
  obtain ⟨k, hk⟩ : Odd p := hp.odd_of_ne_two hp2
  have hk' : p = 2 * k + 1 := hk
  rw [indepElt, Finset.prod_eq_zero_iff, mem_zmultiples_iff_of_prime hP₀ (Point.some_ne_zero h₀)]
  constructor
  · rintro ⟨a, ha, hzero⟩
    rw [Finset.mem_Icc] at ha
    have hap : a < p := by omega
    obtain ⟨hΨ, xa, ya, hxa, haP, hmf⟩ := exists_nsmul_eq_some_of_prime h₀ hP₀ ha.1 hap
    have hx : x = xa := mul_right_cancel₀ hΨ (by rw [hmf]; exact sub_eq_zero.mp hzero)
    subst hx
    rcases some_eq_or_eq_neg_of_x_eq h hxa with heq | heq
    · exact ⟨a, hap, by rw [haP, heq]⟩
    · refine ⟨p - a, by omega, ?_⟩
      have : (p - a) • Point.some x₀ y₀ h₀ + a • Point.some x₀ y₀ h₀ = 0 := by
        rw [← add_nsmul, Nat.sub_add_cancel hap.le, hP₀]
      rw [eq_neg_of_add_eq_zero_left this, haP, heq]
  · rintro ⟨n, hnp, hnP⟩
    have hn0 : n ≠ 0 := by
      rintro rfl
      rw [zero_nsmul] at hnP
      exact Point.some_ne_zero h hnP.symm

    by_cases hle : 2 * n ≤ p - 1
    · refine ⟨n, Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩
      obtain ⟨hΨ, xa, ya, hxa, haP, hmf⟩ := exists_nsmul_eq_some_of_prime h₀ hP₀ (by omega) hnp
      rw [hnP] at haP
      cases haP
      rw [hmf, sub_self]
    · refine ⟨p - n, Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩
      obtain ⟨hΨ, xa, ya, hxa, haP, hmf⟩ :=
        exists_nsmul_eq_some_of_prime h₀ hP₀ (a := p - n) (by omega) (by omega)
      have hneg : (p - n) • Point.some x₀ y₀ h₀ = -Point.some x y h := by
        have : (p - n) • Point.some x₀ y₀ h₀ + n • Point.some x₀ y₀ h₀ = 0 := by
          rw [← add_nsmul, Nat.sub_add_cancel hnp.le, hP₀]
        rw [eq_neg_of_add_eq_zero_left this, hnP]
      rw [hneg, Point.neg_some] at haP
      cases haP
      rw [hmf, sub_self]

end FieldDictionary

section Existence

variable {K : Type u} [Field K] [IsAlgClosed K] (W : WeierstrassCurve K) {p : ℕ} [Fact p.Prime]

end Existence

end ModularCurve

theorem solution
    {F : Type u} [Field F] [DecidableEq F] {W : WeierstrassCurve F} {p : ℕ} [Fact p.Prime]
    (hp2 : p ≠ 2) {x₀ y₀ x y : F} (h₀ : W.toAffine.Nonsingular x₀ y₀)
    (h : W.toAffine.Nonsingular x y)
    (hP₀ : p • WeierstrassCurve.Affine.Point.some x₀ y₀ h₀ = 0) :
    ModularCurve.indepElt W p x₀ x = 0 ↔
      WeierstrassCurve.Affine.Point.some x y h ∈
        AddSubgroup.zmultiples (WeierstrassCurve.Affine.Point.some x₀ y₀ h₀) :=
  ModularCurve.indepElt_eq_zero_iff_mem_zmultiples' hp2 h₀ h hP₀
