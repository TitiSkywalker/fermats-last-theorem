import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Quotient
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Quotient
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.AssociatedPrime.Localization
import Mathlib.RingTheory.Ideal.NatInt
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_Module_exists_ne_zero_forall_smul_eq_smul_of_algHom

namespace P2MW.S_Module_End_isNilpotent_of_mem_adjoin_of_forall_eigenvector_apply_eq_zero

set_option autoImplicit false

namespace C3ESNil

open Module

variable {K : Type*} [Field K] [IsAlgClosed K] {V : Type*} [AddCommGroup V] [Module K V]
  [FiniteDimensional K V] {ι : Type*}

theorem exists_algHom_ker_eq {B : Type*} [CommRing B] [Algebra K B] [Module.Finite K B]
    (𝔪 : Ideal B) [h𝔪 : 𝔪.IsMaximal] : ∃ ψ : B →ₐ[K] K, ∀ b : B, ψ b = 0 ↔ b ∈ 𝔪 := by
  haveI : Module.Finite K (B ⧸ 𝔪) := Module.Finite.of_surjective (Ideal.Quotient.mkₐ K 𝔪).toLinearMap
    Ideal.Quotient.mk_surjective
  haveI : Algebra.IsIntegral K (B ⧸ 𝔪) := Algebra.IsIntegral.of_finite K _
  letI : Field (B ⧸ 𝔪) := Ideal.Quotient.field 𝔪
  have hbij : Function.Bijective (algebraMap K (B ⧸ 𝔪)) :=
    IsAlgClosed.algebraMap_bijective_of_isIntegral (k := K) (K := B ⧸ 𝔪)
  let e : K ≃ₐ[K] B ⧸ 𝔪 := AlgEquiv.ofBijective (Algebra.ofId K (B ⧸ 𝔪)) hbij
  refine ⟨(e.symm : B ⧸ 𝔪 →ₐ[K] K).comp (Ideal.Quotient.mkₐ K 𝔪), fun b => ?_⟩
  rw [AlgHom.comp_apply, Ideal.Quotient.mkₐ_eq_mk, ← Ideal.Quotient.eq_zero_iff_mem]
  constructor
  · intro h
    have := congrArg e h
    rwa [AlgEquiv.coe_algHom, AlgEquiv.apply_symm_apply, map_zero] at this
  · intro h
    rw [h, AlgEquiv.coe_algHom, map_zero]

open scoped IsMulCommutative in

theorem main' (t : ι → Module.End K V) (B : Subalgebra K (Module.End K V)) [IsMulCommutative ↥B]
    (htB : ∀ i, t i ∈ B) (a : Module.End K V) (ha : a ∈ B)
    (h : ∀ (χ : ι → K) (v : V), v ≠ 0 → (∀ i, t i v = χ i • v) → a v = 0) :
    IsNilpotent a := by
  letI : CommRing ↥B := inferInstance
  haveI : IsArtinianRing ↥B := IsArtinianRing.of_finite K ↥B
  let b : ↥B := ⟨a, ha⟩

  have hmax : ∀ 𝔪 : Ideal ↥B, 𝔪.IsMaximal → b ∈ 𝔪 := by
    intro 𝔪 h𝔪
    obtain ⟨ψ, hψ⟩ := exists_algHom_ker_eq (K := K) 𝔪
    obtain ⟨v, hv0, hv⟩ := Module.exists_ne_zero_forall_smul_eq_smul_of_algHom (V := V) ψ
    have hab : a v = 0 := h (fun i => ψ ⟨t i, htB i⟩) v hv0 fun i => hv ⟨t i, htB i⟩
    have hbv : ψ b • v = 0 := by rw [← hv b]; exact hab
    exact (hψ b).mp ((smul_eq_zero.mp hbv).resolve_right hv0)
  have hjac : b ∈ (⊥ : Ideal ↥B).jacobson := by
    rw [Ideal.jacobson, Ideal.mem_sInf]
    rintro 𝔪 ⟨-, h𝔪⟩
    exact hmax 𝔪 h𝔪
  obtain ⟨m, hm⟩ := IsArtinianRing.isNilpotent_jacobson_bot (R := ↥B)
  have hbm : b ^ m ∈ ((⊥ : Ideal ↥B).jacobson) ^ m := Ideal.pow_mem_pow hjac m
  rw [hm] at hbm
  change b ^ m ∈ (⊥ : Ideal ↥B) at hbm
  rw [Ideal.mem_bot] at hbm
  refine ⟨m, ?_⟩
  have := congrArg (Subtype.val : ↥B → Module.End K V) hbm
  simpa using this

theorem main (t : ι → Module.End K V) (ht : ∀ i j, Commute (t i) (t j))
    (a : Module.End K V) (ha : a ∈ Algebra.adjoin K (Set.range t))
    (h : ∀ (χ : ι → K) (v : V), v ≠ 0 → (∀ i, t i v = χ i • v) → a v = 0) :
    IsNilpotent a :=
  haveI : IsMulCommutative ↥(Algebra.adjoin K (Set.range t)) := Algebra.isMulCommutative_adjoin K (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩; exact (ht i j).eq)
  main' t _ (fun i => Algebra.subset_adjoin (Set.mem_range_self i)) a ha h

end C3ESNil

theorem solution
    {K : Type*} [Field K] [IsAlgClosed K] {V : Type*} [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] {ι : Type*} (t : ι → Module.End K V) (ht : ∀ i j, Commute (t i) (t j))
    (a : Module.End K V) (ha : a ∈ Algebra.adjoin K (Set.range t))
    (h : ∀ (χ : ι → K) (v : V), v ≠ 0 → (∀ i, t i v = χ i • v) → a v = 0) :
    IsNilpotent a :=
  C3ESNil.main t ht a ha h

end S_Module_End_isNilpotent_of_mem_adjoin_of_forall_eigenvector_apply_eq_zero
end P2MW

-- merged from Theorems/Thm_Module_End_isNilpotent_of_mem_adjoin_of_forall_eigenvector_apply_eq_zero.lean
section
set_option autoImplicit false

theorem Module.End.isNilpotent_of_mem_adjoin_of_forall_eigenvector_apply_eq_zero
    {K : Type*} [Field K] [IsAlgClosed K] {V : Type*} [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] {ι : Type*} (t : ι → Module.End K V) (ht : ∀ i j, Commute (t i) (t j))
    (a : Module.End K V) (ha : a ∈ Algebra.adjoin K (Set.range t))
    (h : ∀ (χ : ι → K) (v : V), v ≠ 0 → (∀ i, t i v = χ i • v) → a v = 0) :
    IsNilpotent a := by p2m_exact_reverting @_root_.P2MW.S_Module_End_isNilpotent_of_mem_adjoin_of_forall_eigenvector_apply_eq_zero.solution

end
