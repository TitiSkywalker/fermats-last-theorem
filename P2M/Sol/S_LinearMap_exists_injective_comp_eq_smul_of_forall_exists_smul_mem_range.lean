import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LinearMap_exists_injective_comp_eq_smul_of_forall_exists_smul_mem_range

set_option autoImplicit false
set_option maxHeartbeats 800000

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪]
    {R : Type} [CommRing R] [Algebra 𝒪 R]
    {V : Type} [AddCommGroup V] [Module R V] [Module 𝒪 V] [IsScalarTower 𝒪 R V] [Module.Finite 𝒪 V]
    {Y : Type} [AddCommGroup Y] [Module R Y] [Module 𝒪 Y] [IsScalarTower 𝒪 R Y]
    {M : Type} [AddCommGroup M] [Module R M] [Module 𝒪 M] [IsScalarTower 𝒪 R M]
    (htf : ∀ (a : 𝒪) (m : M), a ≠ 0 → a • m = 0 → m = 0)
    (ι : Y →ₗ[R] M) (hι : Function.Injective ι)
    (hloc : ∀ m : M, ∃ a : 𝒪, a ≠ 0 ∧ a • m ∈ LinearMap.range ι)
    (J : V →ₗ[R] M) (hJ : Function.Injective J) :
    ∃ (a : 𝒪) (_ : a ≠ 0) (j : V →ₗ[R] Y), Function.Injective j ∧ ∀ v : V, ι (j v) = a • J v := by
  classical

  obtain ⟨s, hs⟩ := Module.finite_def.mp (inferInstance : Module.Finite 𝒪 V)
  choose c hc0 hc using fun m : M => hloc m
  set a : 𝒪 := ∏ v ∈ s, c (J v) with ha_def
  have ha : a ≠ 0 := by rw [ha_def]; exact Finset.prod_ne_zero_iff.mpr fun v _ => hc0 (J v)

  let N : Submodule 𝒪 M := (LinearMap.range ι).restrictScalars 𝒪
  have hN_smul : ∀ (b : 𝒪) (m : M), m ∈ N → b • m ∈ N := fun b m hm => N.smul_mem b hm
  let T : V →ₗ[𝒪] M := a • J.restrictScalars 𝒪
  have hT : ∀ v, T v = a • J v := fun v => rfl
  have hgen : ∀ v ∈ s, T v ∈ N := by
    intro v hv
    rw [hT, ha_def, ← Finset.prod_erase_mul s (fun w => c (J w)) hv, mul_smul]
    exact hN_smul _ _ (hc (J v))
  have hall : ∀ v : V, a • J v ∈ LinearMap.range ι := by
    have hle : (⊤ : Submodule 𝒪 V) ≤ N.comap T := by
      rw [← hs, Submodule.span_le]
      intro v hv
      exact hgen v hv
    intro v
    exact hle (Submodule.mem_top (x := v))

  let K : V →ₗ[R] M := (algebraMap 𝒪 R a) • J
  have hK : ∀ v, K v = a • J v := fun v => by
    show (algebraMap 𝒪 R a) • J v = a • J v
    exact algebraMap_smul R a (J v)
  have hKr : ∀ v, K v ∈ LinearMap.range ι := fun v => by rw [hK]; exact hall v
  let e := LinearEquiv.ofInjective ι hι
  let j : V →ₗ[R] Y := e.symm.toLinearMap ∘ₗ LinearMap.codRestrict (LinearMap.range ι) K hKr
  have hj : ∀ v, ι (j v) = a • J v := by
    intro v
    have h1 : (e (j v) : M) = (LinearMap.codRestrict (LinearMap.range ι) K hKr v : M) := by
      simp only [j, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply, LinearEquiv.apply_symm_apply]
    rw [LinearEquiv.ofInjective_apply, LinearMap.codRestrict_apply] at h1
    rw [h1, hK]
  refine ⟨a, ha, j, ?_, hj⟩
  intro v w hvw
  have h := congrArg ι hvw
  rw [hj, hj, ← sub_eq_zero, ← smul_sub, ← map_sub] at h
  have := htf a _ ha h
  exact sub_eq_zero.mp (hJ (by rw [this, map_zero]))

end S_LinearMap_exists_injective_comp_eq_smul_of_forall_exists_smul_mem_range
end P2MW

-- merged from Theorems/Thm_LinearMap_exists_injective_comp_eq_smul_of_forall_exists_smul_mem_range.lean
section
set_option autoImplicit false

theorem LinearMap.exists_injective_comp_eq_smul_of_forall_exists_smul_mem_range
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪]
    {R : Type} [CommRing R] [Algebra 𝒪 R]
    {V : Type} [AddCommGroup V] [Module R V] [Module 𝒪 V] [IsScalarTower 𝒪 R V] [Module.Finite 𝒪 V]
    {Y : Type} [AddCommGroup Y] [Module R Y] [Module 𝒪 Y] [IsScalarTower 𝒪 R Y]
    {M : Type} [AddCommGroup M] [Module R M] [Module 𝒪 M] [IsScalarTower 𝒪 R M]
    (htf : ∀ (a : 𝒪) (m : M), a ≠ 0 → a • m = 0 → m = 0)
    (ι : Y →ₗ[R] M) (hι : Function.Injective ι)
    (hloc : ∀ m : M, ∃ a : 𝒪, a ≠ 0 ∧ a • m ∈ LinearMap.range ι)
    (J : V →ₗ[R] M) (hJ : Function.Injective J) :
    ∃ (a : 𝒪) (_ : a ≠ 0) (j : V →ₗ[R] Y), Function.Injective j ∧ ∀ v : V, ι (j v) = a • J v := by p2m_exact_reverting @_root_.P2MW.S_LinearMap_exists_injective_comp_eq_smul_of_forall_exists_smul_mem_range.solution

end
