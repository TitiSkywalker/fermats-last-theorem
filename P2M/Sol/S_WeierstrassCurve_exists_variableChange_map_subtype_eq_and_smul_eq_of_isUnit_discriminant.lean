import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.EllipticCurve.Reduction
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_exists_variableChange_map_subtype_eq_and_smul_eq_of_isUnit_discriminant

open Polynomial

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "map_b₄ a₃ a₁ map map_b₂ b₂ variableChange_a₃ a₄ variableChange_b₈ a₂ a₆ isIntegral_iff variableChange_a₆ variableChange_b₆ variableChange_Δ VariableChange.map_u variableChange_a₂ IsIntegral map_b₆ map_injective map_Δ map_a₆ b₆ b₈ variableChange_a₁ map_a₁ map_a₄ Δ VariableChange map_b₈ map_a₂ map_variableChange b₄ map_a₃"
namespace IntegralIsoOfGoodModels
p2m_open "WeierstrassCurve"

variable {L : Type*} [Field L] (A : ValuationSubring L)

theorem mem_of_monic_of_eval₂_eq_zero {q : A[X]} (hq : q.Monic) {x : L}
    (hx : q.eval₂ (algebraMap A L) x = 0) : x ∈ A := by
  have hint : _root_.IsIntegral A x := ⟨q, hq, hx⟩
  obtain ⟨y, hy⟩ := (IsIntegrallyClosed.isIntegral_iff (R := A) (K := L)).mp hint
  rw [← hy]
  exact y.2

theorem mem_of_quadratic {x b c : L} (hb : b ∈ A) (hc : c ∈ A)
    (h : x ^ 2 + b * x + c = 0) : x ∈ A := by
  refine mem_of_monic_of_eval₂_eq_zero A (q := X ^ 2 + (C ⟨b, hb⟩ * X + C ⟨c, hc⟩)) ?_ ?_
  · exact monic_X_pow_add ((degree_linear_le).trans_lt (by norm_num))
  · simp only [eval₂_add, eval₂_X_pow, eval₂_mul, eval₂_C, eval₂_X]
    change x ^ 2 + (b * x + c) = 0
    rw [← h]
    ring

theorem mem_of_quartic {x b c d : L} (hb : b ∈ A) (hc : c ∈ A) (hd : d ∈ A)
    (h : x ^ 4 + b * x ^ 2 + c * x + d = 0) : x ∈ A := by
  refine mem_of_monic_of_eval₂_eq_zero A
    (q := X ^ 4 + (C ⟨b, hb⟩ * X ^ 2 + C ⟨c, hc⟩ * X + C ⟨d, hd⟩)) ?_ ?_
  · exact monic_X_pow_add ((degree_quadratic_le).trans_lt (by norm_num))
  · simp only [eval₂_add, eval₂_X_pow, eval₂_mul, eval₂_C, eval₂_X]
    change x ^ 4 + (b * x ^ 2 + c * x + d) = 0
    rw [← h]
    ring

theorem exists_unit_coe_eq {E₁ E₂ : WeierstrassCurve A} (h₁ : IsUnit E₁.Δ) (h₂ : IsUnit E₂.Δ)
    {C : WeierstrassCurve.VariableChange L} (hC : C • E₁.map A.subtype = E₂.map A.subtype) :
    ∃ u₀ : Aˣ, ((u₀ : A) : L) = (C.u : L) := by
  have hΔ : (E₂.Δ : L) = ((C.u⁻¹ : Lˣ) : L) ^ 12 * (E₁.Δ : L) := by
    have h := congrArg WeierstrassCurve.Δ hC
    rw [WeierstrassCurve.variableChange_Δ, WeierstrassCurve.map_Δ, WeierstrassCurve.map_Δ] at h
    exact h.symm
  have hu0 : (C.u : L) ≠ 0 := C.u.ne_zero
  rcases A.mem_or_inv_mem (C.u : L) with hu | hu
  ·
    have hrel : (⟨(C.u : L), hu⟩ : A) ^ 12 * E₂.Δ = E₁.Δ := by
      apply Subtype.ext
      push_cast
      rw [hΔ, Units.val_inv_eq_inv_val]
      field_simp
    have hunit : IsUnit ((⟨(C.u : L), hu⟩ : A) ^ 12) :=
      isUnit_of_mul_isUnit_left (hrel ▸ h₁)
    obtain ⟨u₀, hu₀⟩ := (isUnit_pow_iff (by norm_num)).mp hunit
    exact ⟨u₀, by rw [hu₀]⟩
  ·
    have hrel : (⟨(C.u : L)⁻¹, hu⟩ : A) ^ 12 * E₁.Δ = E₂.Δ := by
      apply Subtype.ext
      push_cast
      rw [hΔ, Units.val_inv_eq_inv_val]
    have hunit : IsUnit ((⟨(C.u : L)⁻¹, hu⟩ : A) ^ 12) :=
      isUnit_of_mul_isUnit_left (hrel ▸ h₂)
    obtain ⟨u₀, hu₀⟩ := (isUnit_pow_iff (by norm_num)).mp hunit
    refine ⟨u₀⁻¹, ?_⟩
    have h3 : ((u₀ : A) : L) = (C.u : L)⁻¹ := by rw [hu₀]
    have h4 : (((u₀⁻¹ : Aˣ) : A) : L) * ((u₀ : A) : L) = 1 := by
      have h5 : ((u₀⁻¹ : Aˣ) : A) * (u₀ : A) = 1 := Units.inv_mul u₀
      exact_mod_cast congrArg (fun z : A => (z : L)) h5
    rw [h3] at h4
    exact (mul_inv_eq_one₀ hu0).mp h4

theorem main (E₁ E₂ : WeierstrassCurve A) (h₁ : IsUnit E₁.Δ) (h₂ : IsUnit E₂.Δ)
    (C : WeierstrassCurve.VariableChange L) (hC : C • E₁.map A.subtype = E₂.map A.subtype) :
    ∃ C₀ : WeierstrassCurve.VariableChange A, C₀.map A.subtype = C ∧ C₀ • E₁ = E₂ := by
  obtain ⟨u₀, hu₀⟩ := exists_unit_coe_eq A h₁ h₂ hC
  set u : L := (C.u : L) with hu_def
  have hu0 : u ≠ 0 := C.u.ne_zero
  have huA : u ∈ A := hu₀ ▸ (u₀ : A).2
  have hui : ((C.u⁻¹ : Lˣ) : L) = u⁻¹ := Units.val_inv_eq_inv_val _

  have hb₆ := congrArg WeierstrassCurve.b₆ hC
  have hb₈ := congrArg WeierstrassCurve.b₈ hC
  have ha₁ := congrArg WeierstrassCurve.a₁ hC
  have ha₂ := congrArg WeierstrassCurve.a₂ hC
  have ha₃ := congrArg WeierstrassCurve.a₃ hC
  have ha₆ := congrArg WeierstrassCurve.a₆ hC
  have hsub : ∀ z : A, A.subtype z = (z : L) := fun _ => rfl
  simp only [hsub, WeierstrassCurve.variableChange_b₆, WeierstrassCurve.variableChange_b₈,
    WeierstrassCurve.variableChange_a₁, WeierstrassCurve.variableChange_a₂,
    WeierstrassCurve.variableChange_a₃, WeierstrassCurve.variableChange_a₆,
    WeierstrassCurve.map_b₆, WeierstrassCurve.map_b₈, WeierstrassCurve.map_a₁,
    WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃, WeierstrassCurve.map_a₄,
    WeierstrassCurve.map_a₆, WeierstrassCurve.map_b₂, WeierstrassCurve.map_b₄, hui]
    at hb₆ hb₈ ha₁ ha₂ ha₃ ha₆

  have hr : C.r ∈ A := by
    refine mem_of_quartic A (b := -(E₁.b₄ : L)) (c := -(2 * E₁.b₆ + u ^ 6 * E₂.b₆ : L))
      (d := -(E₁.b₈ - u ^ 8 * E₂.b₈ : L)) ?_ ?_ ?_ ?_
    · exact A.toSubring.neg_mem (E₁.b₄).2
    · exact A.toSubring.neg_mem (A.toSubring.add_mem (A.toSubring.mul_mem (by norm_num) (E₁.b₆).2)
        (A.toSubring.mul_mem (A.toSubring.pow_mem huA 6) (E₂.b₆).2))
    · exact A.toSubring.neg_mem (A.toSubring.sub_mem (E₁.b₈).2
        (A.toSubring.mul_mem (A.toSubring.pow_mem huA 8) (E₂.b₈).2))
    · have e6 : u ^ 6 * (E₂.b₆ : L) = E₁.b₆ + 2 * C.r * E₁.b₄ + C.r ^ 2 * E₁.b₂ + 4 * C.r ^ 3 := by
        rw [← hb₆]; field_simp
      have e8 : u ^ 8 * (E₂.b₈ : L) =
          E₁.b₈ + 3 * C.r * E₁.b₆ + 3 * C.r ^ 2 * E₁.b₄ + C.r ^ 3 * E₁.b₂ + 3 * C.r ^ 4 := by
        rw [← hb₈]; field_simp
      linear_combination e8 - C.r * e6

  have hs : C.s ∈ A := by
    refine mem_of_quadratic A (b := (E₁.a₁ : L)) (c := (u ^ 2 * E₂.a₂ - E₁.a₂ - 3 * C.r : L))
      (E₁.a₁).2 ?_ ?_
    · exact A.toSubring.sub_mem (A.toSubring.sub_mem
        (A.toSubring.mul_mem (A.toSubring.pow_mem huA 2) (E₂.a₂).2) (E₁.a₂).2)
        (A.toSubring.mul_mem (by norm_num) hr)
    · have e2 : u ^ 2 * (E₂.a₂ : L) = E₁.a₂ - C.s * E₁.a₁ + 3 * C.r - C.s ^ 2 := by
        rw [← ha₂]; field_simp
      linear_combination e2

  have ht : C.t ∈ A := by
    refine mem_of_quadratic A (b := (E₁.a₃ + C.r * E₁.a₁ : L))
      (c := (u ^ 6 * E₂.a₆ - E₁.a₆ - C.r * E₁.a₄ - C.r ^ 2 * E₁.a₂ - C.r ^ 3 : L)) ?_ ?_ ?_
    · exact A.toSubring.add_mem (E₁.a₃).2 (A.toSubring.mul_mem hr (E₁.a₁).2)
    · exact A.toSubring.sub_mem (A.toSubring.sub_mem (A.toSubring.sub_mem (A.toSubring.sub_mem
        (A.toSubring.mul_mem (A.toSubring.pow_mem huA 6) (E₂.a₆).2) (E₁.a₆).2)
        (A.toSubring.mul_mem hr (E₁.a₄).2))
        (A.toSubring.mul_mem (A.toSubring.pow_mem hr 2) (E₁.a₂).2)) (A.toSubring.pow_mem hr 3)
    · have e6 : u ^ 6 * (E₂.a₆ : L) = E₁.a₆ + C.r * E₁.a₄ + C.r ^ 2 * E₁.a₂ + C.r ^ 3
          - C.t * E₁.a₃ - C.t ^ 2 - C.r * C.t * E₁.a₁ := by
        rw [← ha₆]; field_simp
      linear_combination e6

  refine ⟨⟨u₀, ⟨C.r, hr⟩, ⟨C.s, hs⟩, ⟨C.t, ht⟩⟩, ?_, ?_⟩
  · ext
    · simp only [WeierstrassCurve.VariableChange.map_u, Units.coe_map]
      exact hu₀
    · rfl
    · rfl
    · rfl
  · apply WeierstrassCurve.map_injective A.subtype_injective
    dsimp only
    rw [← WeierstrassCurve.map_variableChange, ← hC]
    congr 1
    ext
    · simp only [WeierstrassCurve.VariableChange.map_u, Units.coe_map]
      exact hu₀
    · rfl
    · rfl
    · rfl

end WeierstrassCurve.IntegralIsoOfGoodModels

theorem solution {L : Type*} [Field L] (A : ValuationSubring L) (E₁ E₂ : WeierstrassCurve A) (h₁ : IsUnit E₁.Δ) (h₂ : IsUnit E₂.Δ) (C : WeierstrassCurve.VariableChange L) (hC : C • E₁.map A.subtype = E₂.map A.subtype) : ∃ C₀ : WeierstrassCurve.VariableChange A, C₀.map A.subtype = C ∧ C₀ • E₁ = E₂ :=
  WeierstrassCurve.IntegralIsoOfGoodModels.main A E₁ E₂ h₁ h₂ C hC

end S_WeierstrassCurve_exists_variableChange_map_subtype_eq_and_smul_eq_of_isUnit_discriminant
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_exists_variableChange_map_subtype_eq_and_smul_eq_of_isUnit_discriminant.lean
section
theorem WeierstrassCurve.exists_variableChange_map_subtype_eq_and_smul_eq_of_isUnit_discriminant {L : Type*} [Field L] (A : ValuationSubring L) (E₁ E₂ : WeierstrassCurve A) (h₁ : IsUnit E₁.Δ) (h₂ : IsUnit E₂.Δ) (C : WeierstrassCurve.VariableChange L) (hC : C • E₁.map A.subtype = E₂.map A.subtype) : ∃ C₀ : WeierstrassCurve.VariableChange A, C₀.map A.subtype = C ∧ C₀ • E₁ = E₂ := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_exists_variableChange_map_subtype_eq_and_smul_eq_of_isUnit_discriminant.solution

end
