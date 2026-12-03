import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_exists_forall_eq_pow_smul_of_forall_smul_mem_of_faithful

set_option maxHeartbeats 1600000
set_option autoImplicit false

open Submodule in
theorem solution
    {R : Type} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (ϖ : R) (hϖ : Irreducible ϖ)
    {A : Type} [CommRing A] [Algebra R A]
    {M : Type} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]
    [Module.Finite R M] [NoZeroSMulDivisors R M]
    (hfaith : ∀ t : A, (∀ x : M, t • x = 0) → t = 0) :
    ∃ b : ℕ, ∀ (m : ℕ) (t : A), (∀ x : M, ∃ y : M, t • x = ϖ ^ (m + b) • y) →
      ∃ t' : A, t = ϖ ^ m • t' := by
  classical
  haveI : Module.Free R M := Module.free_of_finite_type_torsion_free'

  let φ : A →ₗ[R] Module.End R M :=
    { toFun := fun t => DistribMulAction.toLinearMap R M t
      map_add' := fun t t' => LinearMap.ext fun x => by
        change (t + t') • x = t • x + t' • x
        exact add_smul t t' x
      map_smul' := fun r t => LinearMap.ext fun x => by
        change (r • t) • x = r • (t • x)
        exact smul_assoc r t x }
  have hφ : ∀ (t : A) (x : M), φ t x = t • x := fun t x => rfl
  have hφinj : ∀ t t' : A, φ t = φ t' → t = t' := by
    intro t t' h
    have h0 : t - t' = 0 := hfaith (t - t') (fun x => by
      have hx := LinearMap.congr_fun h x
      rw [hφ, hφ] at hx
      rw [sub_smul, hx, sub_self])
    exact sub_eq_zero.mp h0

  haveI : IsNoetherian R (Module.End R M) := isNoetherian_of_isNoetherianRing_of_finite R _
  let E := Module.End R M
  let Q := E ⧸ LinearMap.range φ
  haveI : IsNoetherian R Q := inferInstance

  let N : Submodule R Q := torsion' R Q (Submonoid.powers ϖ)
  have hN : ∀ q : Q, q ∈ N ↔ ∃ k : ℕ, ϖ ^ k • q = 0 := by
    intro q
    rw [mem_torsion'_iff]
    constructor
    · rintro ⟨⟨a, k, rfl⟩, ha⟩
      exact ⟨k, ha⟩
    · rintro ⟨k, hk⟩
      exact ⟨⟨ϖ ^ k, k, rfl⟩, hk⟩
  obtain ⟨s, hs⟩ : N.FG := IsNoetherian.noetherian N
  have hgen : ∀ q ∈ s, ∃ k : ℕ, ϖ ^ k • (q : Q) = 0 := by
    intro q hq
    have : q ∈ N := hs ▸ subset_span hq
    exact (hN q).1 this
  choose! kq hkq using hgen
  let b : ℕ := s.sup kq
  have hb' : ∀ q ∈ span R (s : Set Q), ϖ ^ b • q = 0 := by
    intro q hqN
    induction hqN using span_induction with
    | mem q hq =>
        have hle : kq q ≤ b := Finset.le_sup hq
        obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le hle
        rw [hc, add_comm, pow_add, mul_smul, hkq q hq, smul_zero]
    | zero => exact smul_zero _
    | add q q' _ _ h h' => rw [smul_add, h, h', add_zero]
    | smul r q _ h => rw [smul_comm, h, smul_zero]
  have hb : ∀ q : Q, (∃ k : ℕ, ϖ ^ k • q = 0) → ϖ ^ b • q = 0 := by
    intro q hq
    exact hb' q (by rw [hs]; exact (hN q).2 hq)
  refine ⟨b, fun m t ht => ?_⟩

  choose y hy using ht
  have hinj : Function.Injective (fun z : M => ϖ ^ (m + b) • z) :=
    smul_right_injective M (pow_ne_zero _ hϖ.ne_zero)
  have hy_add : ∀ x x' : M, y (x + x') = y x + y x' := by
    intro x x'
    apply hinj
    simp only [smul_add, ← hy, smul_add]
  have hy_smul : ∀ (r : R) (x : M), y (r • x) = r • y x := by
    intro r x
    apply hinj
    simp only
    rw [← hy, smul_comm t r x, hy x, smul_comm]
  let u : E := { toFun := y, map_add' := hy_add, map_smul' := hy_smul }
  have hu : ϖ ^ (m + b) • u = φ t := by
    ext x
    rw [LinearMap.smul_apply, hφ]
    exact (hy x).symm

  have hcls : ϖ ^ b • u ∈ LinearMap.range φ := by
    have h1 : ϖ ^ (m + b) • (LinearMap.range φ).mkQ u = 0 := by
      rw [← map_smul, hu]
      exact (Submodule.Quotient.mk_eq_zero _).2 (LinearMap.mem_range_self φ t)
    have h2 := hb _ ⟨m + b, h1⟩
    rw [← map_smul] at h2
    exact (Submodule.Quotient.mk_eq_zero _).1 h2
  obtain ⟨t₁, ht₁⟩ := hcls
  refine ⟨t₁, hφinj _ _ ?_⟩
  rw [← hu, map_smul, ht₁, pow_add, mul_smul]

end S_exists_forall_eq_pow_smul_of_forall_smul_mem_of_faithful
end P2MW

-- merged from Theorems/Thm_exists_forall_eq_pow_smul_of_forall_smul_mem_of_faithful.lean
section
theorem exists_forall_eq_pow_smul_of_forall_smul_mem_of_faithful
    {R : Type} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (ϖ : R) (hϖ : Irreducible ϖ)
    {A : Type} [CommRing A] [Algebra R A]
    {M : Type} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]
    [Module.Finite R M] [NoZeroSMulDivisors R M]
    (hfaith : ∀ t : A, (∀ x : M, t • x = 0) → t = 0) :
    ∃ b : ℕ, ∀ (m : ℕ) (t : A), (∀ x : M, ∃ y : M, t • x = ϖ ^ (m + b) • y) →
      ∃ t' : A, t = ϖ ^ m • t' := by p2m_exact_reverting @_root_.P2MW.S_exists_forall_eq_pow_smul_of_forall_smul_mem_of_faithful.solution

end
