import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.NormTrace
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.LevelOne.Basic
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_SlashInvariantForm_coe_trace_slash_eq_coe_trace_of_coe_eq_slash

set_option autoImplicit false

open scoped MatrixGroups ModularForm
open UpperHalfPlane

namespace TraceEquiv

variable {𝒢 ℋ : Subgroup (GL (Fin 2) ℝ)} (A W : GL (Fin 2) ℝ)
  (hA : ∀ x ∈ 𝒢, A * x * A⁻¹ ∈ 𝒢) (hW : ∀ x ∈ ℋ, W * x * W⁻¹ ∈ ℋ) (hW' : ∀ x ∈ ℋ, W⁻¹ * x * W ∈ ℋ)
  (hAW : A * W⁻¹ ∈ ℋ)

include hW hAW in
theorem mem_fwd (r : ℋ) : W * (r : GL (Fin 2) ℝ) * A⁻¹ ∈ ℋ := by
  have h1 : W * (r : GL (Fin 2) ℝ) * W⁻¹ ∈ ℋ := hW r r.2
  have h2 : W * A⁻¹ ∈ ℋ := by
    have := ℋ.inv_mem hAW
    rwa [mul_inv_rev, inv_inv] at this
  have := ℋ.mul_mem h1 h2
  rwa [mul_assoc, inv_mul_cancel_left] at this

include hW' hAW in
theorem mem_bwd (r : ℋ) : W⁻¹ * (r : GL (Fin 2) ℝ) * A ∈ ℋ := by
  have h1 : W⁻¹ * (r : GL (Fin 2) ℝ) * W ∈ ℋ := hW' r r.2
  have h2 : W⁻¹ * (A * W⁻¹) * W ∈ ℋ := hW' _ hAW
  rw [mul_assoc, inv_mul_cancel_right] at h2
  have := ℋ.mul_mem h1 h2
  rwa [mul_assoc, mul_inv_cancel_left] at this

def fwd (r : ℋ) : ℋ := ⟨W * (r : GL (Fin 2) ℝ) * A⁻¹, mem_fwd A W hW hAW r⟩

def bwd (r : ℋ) : ℋ := ⟨W⁻¹ * (r : GL (Fin 2) ℝ) * A, mem_bwd A W hW' hAW r⟩

include hA in
theorem fwd_rel (a b : ℋ) (h : QuotientGroup.leftRel (𝒢.subgroupOf ℋ) a b) :
    QuotientGroup.leftRel (𝒢.subgroupOf ℋ) (fwd A W hW hAW a) (fwd A W hW hAW b) := by
  rw [QuotientGroup.leftRel_apply, Subgroup.mem_subgroupOf] at h ⊢
  have : ((fwd A W hW hAW a)⁻¹ * fwd A W hW hAW b : ℋ) =
      (A * ((a : GL (Fin 2) ℝ)⁻¹ * b) * A⁻¹ : GL (Fin 2) ℝ) := by
    simp only [fwd, Subgroup.coe_mul, InvMemClass.coe_inv, mul_inv_rev, inv_inv]
    group
  rw [this]
  exact hA _ (by simpa using h)

theorem bwd_rel (hA' : ∀ x ∈ 𝒢, A⁻¹ * x * A ∈ 𝒢) (a b : ℋ) (h : QuotientGroup.leftRel (𝒢.subgroupOf ℋ) a b) :
    QuotientGroup.leftRel (𝒢.subgroupOf ℋ) (bwd A W hW' hAW a) (bwd A W hW' hAW b) := by
  rw [QuotientGroup.leftRel_apply, Subgroup.mem_subgroupOf] at h ⊢
  have : ((bwd A W hW' hAW a)⁻¹ * bwd A W hW' hAW b : ℋ) =
      (A⁻¹ * ((a : GL (Fin 2) ℝ)⁻¹ * b) * A : GL (Fin 2) ℝ) := by
    simp only [bwd, Subgroup.coe_mul, InvMemClass.coe_inv, mul_inv_rev, inv_inv]
    group
  rw [this]
  exact hA' _ (by simpa using h)

def quotEquiv (hA' : ∀ x ∈ 𝒢, A⁻¹ * x * A ∈ 𝒢) :
    ℋ ⧸ 𝒢.subgroupOf ℋ ≃ ℋ ⧸ 𝒢.subgroupOf ℋ where
  toFun := Quotient.map' (fwd A W hW hAW) (fwd_rel A W hA hW hAW)
  invFun := Quotient.map' (bwd A W hW' hAW) (bwd_rel A W hW' hAW hA')
  left_inv q := by
    induction q using Quotient.inductionOn with
    | h r =>
      show Quotient.mk _ (bwd A W hW' hAW (fwd A W hW hAW r)) = Quotient.mk _ r
      congr 1
      ext1
      simp only [bwd, fwd]
      group
  right_inv q := by
    induction q using Quotient.inductionOn with
    | h r =>
      show Quotient.mk _ (fwd A W hW hAW (bwd A W hW' hAW r)) = Quotient.mk _ r
      congr 1
      ext1
      simp only [bwd, fwd]
      group

end TraceEquiv

open TraceEquiv in
theorem solution
    {𝒢 ℋ : Subgroup (GL (Fin 2) ℝ)} [𝒢.IsFiniteRelIndex ℋ] {k : ℤ}
    {F G : Type*} [FunLike F UpperHalfPlane ℂ] [FunLike G UpperHalfPlane ℂ]
    [SlashInvariantFormClass F 𝒢 k] [SlashInvariantFormClass G 𝒢 k]
    (f : F) (g : G) (A W : GL (Fin 2) ℝ) (hg : (⇑g : UpperHalfPlane → ℂ) = (⇑f : UpperHalfPlane → ℂ) ∣[k] A)
    (hA : ∀ x ∈ 𝒢, A * x * A⁻¹ ∈ 𝒢) (hA' : ∀ x ∈ 𝒢, A⁻¹ * x * A ∈ 𝒢)
    (hW : ∀ x ∈ ℋ, W * x * W⁻¹ ∈ ℋ) (hW' : ∀ x ∈ ℋ, W⁻¹ * x * W ∈ ℋ) (hAW : A * W⁻¹ ∈ ℋ) :
    (⇑(SlashInvariantForm.trace ℋ f) : UpperHalfPlane → ℂ) ∣[k] W = ⇑(SlashInvariantForm.trace ℋ g) := by
  classical
  letI := Fintype.ofFinite (ℋ ⧸ 𝒢.subgroupOf ℋ)
  rw [SlashInvariantForm.coe_trace, SlashInvariantForm.coe_trace, SlashAction.sum_slash]
  refine (Fintype.sum_equiv (quotEquiv A W hA hW hW' hAW hA') _ _ fun q => ?_).symm
  induction q using Quotient.inductionOn with
  | h r =>
    show SlashInvariantForm.quotientFunc g ⟦r⟧ = SlashInvariantForm.quotientFunc f ⟦fwd A W hW hAW r⟧ ∣[k] W
    rw [SlashInvariantForm.quotientFunc_mk, SlashInvariantForm.quotientFunc_mk, hg, ← SlashAction.slash_mul,
      ← SlashAction.slash_mul]
    congr 1
    simp only [fwd, mul_inv_rev, inv_inv]
    group

end S_SlashInvariantForm_coe_trace_slash_eq_coe_trace_of_coe_eq_slash
end P2MW

-- merged from Theorems/Thm_SlashInvariantForm_coe_trace_slash_eq_coe_trace_of_coe_eq_slash.lean
section
set_option autoImplicit false

open scoped MatrixGroups ModularForm

theorem SlashInvariantForm.coe_trace_slash_eq_coe_trace_of_coe_eq_slash
    {𝒢 ℋ : Subgroup (GL (Fin 2) ℝ)} [𝒢.IsFiniteRelIndex ℋ] {k : ℤ}
    {F G : Type*} [FunLike F UpperHalfPlane ℂ] [FunLike G UpperHalfPlane ℂ]
    [SlashInvariantFormClass F 𝒢 k] [SlashInvariantFormClass G 𝒢 k]
    (f : F) (g : G) (A W : GL (Fin 2) ℝ) (hg : (⇑g : UpperHalfPlane → ℂ) = (⇑f : UpperHalfPlane → ℂ) ∣[k] A)
    (hA : ∀ x ∈ 𝒢, A * x * A⁻¹ ∈ 𝒢) (hA' : ∀ x ∈ 𝒢, A⁻¹ * x * A ∈ 𝒢)
    (hW : ∀ x ∈ ℋ, W * x * W⁻¹ ∈ ℋ) (hW' : ∀ x ∈ ℋ, W⁻¹ * x * W ∈ ℋ) (hAW : A * W⁻¹ ∈ ℋ) :
    (⇑(SlashInvariantForm.trace ℋ f) : UpperHalfPlane → ℂ) ∣[k] W = ⇑(SlashInvariantForm.trace ℋ g) := by p2m_exact_reverting @_root_.P2MW.S_SlashInvariantForm_coe_trace_slash_eq_coe_trace_of_coe_eq_slash.solution

end
