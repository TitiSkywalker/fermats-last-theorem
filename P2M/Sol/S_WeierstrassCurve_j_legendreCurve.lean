import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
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
import Definitions.Def_ModularCurve_LegendreJ
import P2M.Util
namespace P2MW.S_WeierstrassCurve_j_legendreCurve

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

theorem j_legendreCurve' {K : Type*} [Field K] (t : K) [(legendreCurve t).IsElliptic] :
    (legendreCurve t).j = ModularCurve.legendreJ t := by
  have hΔ := (legendreCurve t).isUnit_Δ.ne_zero
  rw [legendreCurve_Δ] at hΔ
  have h16 : (16 : K) ≠ 0 := fun h => hΔ (by simp [h])
  have h0 : t ≠ 0 := fun h => hΔ (by simp [h])
  have h1 : t - 1 ≠ 0 := fun h => hΔ (by simp [h])
  rw [j, Units.val_inv_eq_inv_val, coe_Δ', legendreCurve_Δ, legendreCurve_c₄, ModularCurve.legendreJ]
  field_simp
  ring

end WeierstrassCurve
p2m_reactivate "P2MW.S_WeierstrassCurve_j_legendreCurve.WeierstrassCurve"

end
p2m_reactivate "P2MW.S_WeierstrassCurve_j_legendreCurve.WeierstrassCurve"

p2m_open "WeierstrassCurve P2MW.S_WeierstrassCurve_j_legendreCurve.WeierstrassCurve"

theorem solution {K : Type*} [Field K] (t : K) [(legendreCurve t).IsElliptic] :
    (legendreCurve t).j = ModularCurve.legendreJ t :=
  WeierstrassCurve.j_legendreCurve' t
