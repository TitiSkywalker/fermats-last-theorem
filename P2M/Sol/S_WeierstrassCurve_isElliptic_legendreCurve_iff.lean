import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_WeierstrassCurve_HasseInvariant
import P2M.Util
namespace P2MW.S_WeierstrassCurve_isElliptic_legendreCurve_iff

set_option autoImplicit false

open Polynomial

noncomputable section

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "isUnit_Δ a₃ a₁ b₂ twoTorsionPolynomial coe_Δ' a₄ a₂ a₆ b₆ b₈ Δ c₄ j b₄ legendreCurve"
p2m_open "WeierstrassCurve"

section invariants

variable {R : Type*} [CommRing R] (t : R)

@[scoped simp] lemma legendreCurve_a₁ : (legendreCurve t).a₁ = 0 := rfl
@[scoped simp] lemma legendreCurve_a₂ : (legendreCurve t).a₂ = -(1 + t) := rfl
@[scoped simp] lemma legendreCurve_a₃ : (legendreCurve t).a₃ = 0 := rfl
@[scoped simp] lemma legendreCurve_a₄ : (legendreCurve t).a₄ = t := rfl
@[scoped simp] lemma legendreCurve_a₆ : (legendreCurve t).a₆ = 0 := rfl

@[scoped simp] lemma legendreCurve_b₂ : (legendreCurve t).b₂ = -4 * (1 + t) := by
  simp [b₂]; ring
@[scoped simp] lemma legendreCurve_b₄ : (legendreCurve t).b₄ = 2 * t := by
  simp [b₄]
@[scoped simp] lemma legendreCurve_b₆ : (legendreCurve t).b₆ = 0 := by
  simp [b₆]
@[scoped simp] lemma legendreCurve_b₈ : (legendreCurve t).b₈ = -t ^ 2 := by
  simp [b₈]
@[scoped simp] lemma legendreCurve_c₄ : (legendreCurve t).c₄ = 16 * (t ^ 2 - t + 1) := by
  simp [c₄]; ring
@[scoped simp] lemma legendreCurve_Δ : (legendreCurve t).Δ = 16 * t ^ 2 * (t - 1) ^ 2 := by
  simp [Δ]; ring

end invariants

theorem isElliptic_legendreCurve_iff' {K : Type*} [Field K] (t : K) (h2 : (2 : K) ≠ 0) :
    (legendreCurve t).IsElliptic ↔ t ≠ 0 ∧ t ≠ 1 := by
  have h16 : (16 : K) ≠ 0 := by
    have : (16 : K) = 2 ^ 4 := by norm_num
    rw [this]; exact pow_ne_zero _ h2
  constructor
  · intro h
    have hΔ := (legendreCurve t).isUnit_Δ.ne_zero
    rw [legendreCurve_Δ] at hΔ
    refine ⟨?_, ?_⟩
    · rintro rfl; simp at hΔ
    · rintro rfl; simp at hΔ
  · rintro ⟨h0, h1⟩
    refine ⟨?_⟩
    rw [legendreCurve_Δ, isUnit_iff_ne_zero]
    exact mul_ne_zero (mul_ne_zero h16 (pow_ne_zero _ h0)) (pow_ne_zero _ (sub_ne_zero.mpr h1))

end WeierstrassCurve
p2m_reactivate "P2MW.S_WeierstrassCurve_isElliptic_legendreCurve_iff.WeierstrassCurve"

end
p2m_reactivate "P2MW.S_WeierstrassCurve_isElliptic_legendreCurve_iff.WeierstrassCurve"

p2m_open "WeierstrassCurve P2MW.S_WeierstrassCurve_isElliptic_legendreCurve_iff.WeierstrassCurve"

theorem solution {K : Type*} [Field K] (t : K) (h2 : (2 : K) ≠ 0) :
    (legendreCurve t).IsElliptic ↔ t ≠ 0 ∧ t ≠ 1 :=
  WeierstrassCurve.isElliptic_legendreCurve_iff' t h2
