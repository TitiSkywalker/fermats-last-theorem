import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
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
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Exact
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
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
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_ComponentGroup
import P2M.Util
namespace P2MW.S_ModularCurve_zmultiples_componentGroupProj_smul_coord_eq_top_of_pairwise_coprime

open ModularCurve Finset

namespace P2mS3VertexGen

variable {ι : Type*} [Fintype ι]

def diffVec [DecidableEq ι] (s s₀ : ι) : characterLattice ι :=
  ⟨Pi.single s 1 - Pi.single s₀ 1, by
    rw [mem_characterLattice]
    simp [Finset.sum_sub_distrib]⟩

@[scoped simp] theorem coe_diffVec [DecidableEq ι] (s s₀ : ι) :
    (diffVec s s₀ : ι → ℤ) = Pi.single s 1 - Pi.single s₀ 1 := rfl

theorem eq_sum_smul_diffVec [DecidableEq ι] (s₀ : ι) (D : characterLattice ι) :
    D = ∑ s, (D : ι → ℤ) s • diffVec s s₀ := by
  apply Subtype.ext
  have hD : ∑ s, (D : ι → ℤ) s = 0 := mem_characterLattice.mp D.2
  rw [Submodule.coe_sum]
  simp only [Submodule.coe_smul, coe_diffVec, smul_sub, Finset.sum_sub_distrib,
    ← Finset.sum_smul, hD, zero_smul, sub_zero]
  ext x
  simp [Finset.sum_apply, Pi.single_apply]

theorem dual_apply_eq_sum [DecidableEq ι] (s₀ : ι) (φ : Module.Dual ℤ (characterLattice ι))
    (D : characterLattice ι) :
    φ D = ∑ s, (D : ι → ℤ) s * φ (diffVec s s₀) := by
  conv_lhs => rw [eq_sum_smul_diffVec s₀ D]
  rw [map_sum]
  exact Finset.sum_congr rfl fun s _ => by rw [map_smul, smul_eq_mul]

theorem exists_forall_dvd_sub (e : ι → ℕ) (he : Pairwise fun s t => (e s).Coprime (e t))
    (v : ι → ℤ) : ∃ c : ℤ, ∀ s, (e s : ℤ) ∣ v s - c := by
  have hI : Pairwise (Function.onFun IsCoprime fun s => Ideal.span ({(e s : ℤ)} : Set ℤ)) := by
    intro s t hst
    show IsCoprime (Ideal.span {(e s : ℤ)}) (Ideal.span {(e t : ℤ)})
    rw [Ideal.isCoprime_span_singleton_iff]
    exact Nat.isCoprime_iff_coprime.mpr (he hst)
  obtain ⟨c, hc⟩ := Ideal.exists_forall_sub_mem_ideal hI v
  refine ⟨c, fun s => ?_⟩
  have h := Ideal.mem_span_singleton.mp (hc s)
  rw [← dvd_neg, neg_sub]
  exact h

abbrev coord (s₀ : ι) : Module.Dual ℤ (characterLattice ι) :=
  (LinearMap.proj s₀ : (ι → ℤ) →ₗ[ℤ] ℤ).comp (characterLattice ι).subtype

theorem coord_apply (s₀ : ι) (D : characterLattice ι) : coord s₀ D = (D : ι → ℤ) s₀ := rfl

theorem exists_gramMap_eq (e : ι → ℕ) (he : Pairwise fun s t => (e s).Coprime (e t))
    (s₀ : ι) (φ : Module.Dual ℤ (characterLattice ι)) :
    ∃ (k : ℤ) (D : characterLattice ι), gramMap e D = φ - k • ((e s₀ : ℤ) • coord s₀) := by
  classical

  set v : ι → ℤ := fun s => φ (diffVec s s₀) with hv
  obtain ⟨c, hc⟩ := exists_forall_dvd_sub e he v
  choose m hm using hc

  set k : ℤ := ∑ s, m s with hk
  let D₀ : ι → ℤ := fun s => m s - k * (Pi.single s₀ (1 : ℤ) : ι → ℤ) s
  have hD₀ : D₀ ∈ characterLattice ι := by
    rw [mem_characterLattice]
    simp only [D₀, Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [Finset.sum_pi_single']
    simp [hk]
  refine ⟨k, ⟨D₀, hD₀⟩, ?_⟩
  apply LinearMap.ext
  intro D'
  have hD' : ∑ s, (D' : ι → ℤ) s = 0 := mem_characterLattice.mp D'.2
  rw [gramMap_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smul_apply,
    coord_apply, dual_apply_eq_sum s₀ φ D', smul_eq_mul, smul_eq_mul]

  have hvs : ∀ s, φ (diffVec s s₀) = c + (e s : ℤ) * m s := fun s => by
    have := hm s; simp only [hv] at this; linarith
  simp only [hvs, mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hD', zero_mul, zero_add]

  simp only [D₀, sub_mul, mul_sub, Finset.sum_sub_distrib]
  have h1 : ∑ s, (e s : ℤ) * (k * (Pi.single s₀ (1 : ℤ) : ι → ℤ) s * (D' : ι → ℤ) s) =
      k * ((e s₀ : ℤ) * (D' : ι → ℤ) s₀) := by
    rw [Finset.sum_eq_single s₀]
    · simp; ring
    · intro s _ hs; simp [hs]
    · intro h; exact absurd (Finset.mem_univ s₀) h
  rw [h1]
  congr 1
  exact Finset.sum_congr rfl fun s _ => by ring

theorem zmultiples_eq_top (e : ι → ℕ) (he : Pairwise fun s t => (e s).Coprime (e t)) (s₀ : ι) :
    AddSubgroup.zmultiples (componentGroupProj e ((e s₀ : ℤ) • coord s₀)) = ⊤ := by
  rw [AddSubgroup.eq_top_iff']
  intro y
  obtain ⟨φ, rfl⟩ := Submodule.mkQ_surjective _ y
  obtain ⟨k, D, hD⟩ := exists_gramMap_eq e he s₀ φ
  have hφ : φ = k • ((e s₀ : ℤ) • coord s₀) + gramMap e D := by rw [hD]; abel
  refine AddSubgroup.mem_zmultiples_iff.mpr ⟨k, ?_⟩
  have h0 : (LinearMap.range (gramMap e)).mkQ (gramMap e D) = 0 := by
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact LinearMap.mem_range_self _ D
  rw [hφ, map_add, h0, add_zero]
  simp only [map_zsmul]

end P2mS3VertexGen
p2m_reactivate "P2MW.S_ModularCurve_zmultiples_componentGroupProj_smul_coord_eq_top_of_pairwise_coprime.P2mS3VertexGen"

theorem solution
    {ι : Type*} [Fintype ι] (e : ι → ℕ) (he : Pairwise fun s t => (e s).Coprime (e t))
    (s₀ : ι) :
    AddSubgroup.zmultiples (componentGroupProj e ((e s₀ : ℤ) •
      (LinearMap.proj s₀ : (ι → ℤ) →ₗ[ℤ] ℤ).comp (characterLattice ι).subtype)) = ⊤ :=
  P2mS3VertexGen.zmultiples_eq_top e he s₀
