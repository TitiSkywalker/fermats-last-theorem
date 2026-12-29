module
public import Mathlib
public import Definitions.Def_ModularCurve_PeriodOf
public import Definitions.Def_ModularCurve_PeriodHomPair
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_periodAlongOf_eq_neg_conj_periodAlongOf_J_smul

set_option autoImplicit false

open UpperHalfPlane Matrix Matrix.SpecialLinearGroup
open scoped MatrixGroups ModularForm ComplexConjugate

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "periodAlongOf periodAlongOf_apply periodOf segmentPoint segmentPath coe_segmentPath period Period.jConjMat Period.jConjSL"
namespace PeriodConj
p2m_open "ModularCurve"

theorem J_smul_segmentPath (τ₀ τ₁ : ℍ) (t : ℝ) :
    UpperHalfPlane.J • ModularCurve.segmentPath τ₀ τ₁ t =
      ModularCurve.segmentPath (UpperHalfPlane.J • τ₀) (UpperHalfPlane.J • τ₁) t := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_J_smul, ModularCurve.coe_segmentPath, ModularCurve.coe_segmentPath,
    ModularCurve.segmentPoint, ModularCurve.segmentPoint, UpperHalfPlane.coe_J_smul,
    UpperHalfPlane.coe_J_smul]
  simp only [Complex.ext_iff, Complex.add_re, Complex.add_im, Complex.neg_re, Complex.neg_im,
    Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_im,
    Complex.conj_re, Complex.conj_im, zero_mul, sub_zero, add_zero]
  constructor <;> ring

theorem periodAlongOf_eq (Γ : Subgroup SL(2, ℤ)) (f g : CuspForm Γ 2)
    (hg : ∀ τ : ℍ, g τ = conj (f (UpperHalfPlane.J • τ))) (τ₀ τ₁ : ℍ) :
    ModularCurve.periodAlongOf Γ τ₀ τ₁ g =
      -conj (ModularCurve.periodAlongOf Γ (UpperHalfPlane.J • τ₀) (UpperHalfPlane.J • τ₁) f) := by
  rw [ModularCurve.periodAlongOf_apply, ModularCurve.periodAlongOf_apply]
  have hint : ∀ t : ℝ, g (ModularCurve.segmentPath τ₀ τ₁ t) * ((τ₁ : ℂ) - τ₀) =
      -conj (f (ModularCurve.segmentPath (UpperHalfPlane.J • τ₀) (UpperHalfPlane.J • τ₁) t) *
        (((UpperHalfPlane.J • τ₁ : ℍ) : ℂ) - ((UpperHalfPlane.J • τ₀ : ℍ) : ℂ))) := by
    intro t
    rw [hg, J_smul_segmentPath, map_mul, UpperHalfPlane.coe_J_smul, UpperHalfPlane.coe_J_smul,
      map_sub, map_neg, map_neg, Complex.conj_conj, Complex.conj_conj]
    ring
  simp_rw [hint]
  rw [intervalIntegral.integral_neg]
  simp only [intervalIntegral, integral_conj, map_sub]

end ModularCurve.PeriodConj

end

theorem solution
    (Γ : Subgroup SL(2, ℤ)) (f g : CuspForm Γ 2)
    (hg : ∀ τ : UpperHalfPlane, g τ = (starRingEnd ℂ) (f (UpperHalfPlane.J • τ)))
    (τ₀ τ₁ : UpperHalfPlane) :
    ModularCurve.periodAlongOf Γ τ₀ τ₁ g =
      -(starRingEnd ℂ) (ModularCurve.periodAlongOf Γ (UpperHalfPlane.J • τ₀) (UpperHalfPlane.J • τ₁) f) :=
  ModularCurve.PeriodConj.periodAlongOf_eq Γ f g hg τ₀ τ₁
