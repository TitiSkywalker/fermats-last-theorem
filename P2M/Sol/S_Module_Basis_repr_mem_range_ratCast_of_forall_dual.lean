import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.LinearIndependent.BaseChange
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.TensorProduct.IsBaseChangeFree
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Module_Basis_repr_mem_range_ratCast_of_forall_dual

set_option autoImplicit false

open scoped BigOperators

namespace RatCoords

theorem exists_sum_smul_eq_of_algebraMap {K : Type*} [Field K] [Algebra K ℂ]
    {ι E : Type*} [Fintype ι] [Fintype E]
    (col : ι → E → K) (β : E → K) (c : ι → ℂ)
    (hc : ∑ i, c i • ((algebraMap K ℂ) ∘ col i) = (algebraMap K ℂ) ∘ β) :
    ∃ x : ι → K, ∑ i, x i • col i = β := by
  classical
  haveI : FaithfulSMul K ℂ :=
    (faithfulSMul_iff_algebraMap_injective K ℂ).mpr (algebraMap K ℂ).injective
  rw [← Submodule.mem_span_range_iff_exists_fun]
  obtain ⟨s, hs_sub, hs_span, hs_li⟩ := exists_linearIndependent K (Set.range col)
  rw [← hs_span]
  by_contra hβ

  let fam : Option s → E → K := fun o => Option.casesOn o β (fun m => (m : E → K))
  have hfam : LinearIndependent K fam := by
    rw [linearIndependent_option]
    refine ⟨?_, ?_⟩
    · exact hs_li
    · show β ∉ Submodule.span K (Set.range (fun m : s => (m : E → K)))
      rwa [Subtype.range_coe_subtype, Set.setOf_mem_eq]

  have hfamC : LinearIndependent ℂ (fun o => (algebraMap K ℂ) ∘ fam o) :=
    (linearIndependent_algebraMap_comp_iff (v := fam)).mpr hfam
  rw [linearIndependent_option] at hfamC
  apply hfamC.2

  show (algebraMap K ℂ) ∘ β ∈
    Submodule.span ℂ (Set.range (fun m : s => (algebraMap K ℂ) ∘ (m : E → K)))
  rw [← hc]
  refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_

  have hcol : col i ∈ Submodule.span K s := by
    rw [hs_span]; exact Submodule.subset_span (Set.mem_range_self i)
  let Φ : (E → K) →ₗ[K] (E → ℂ) :=
    { toFun := fun y => (algebraMap K ℂ) ∘ y
      map_add' := fun y z => by ext e; simp
      map_smul' := fun r y => by ext e; simp [Algebra.smul_def] }
  have h1 : Φ (col i) ∈ Submodule.span K (Φ '' s) := by
    rw [← Submodule.map_span]; exact Submodule.mem_map_of_mem hcol
  have h2 : Submodule.span K (Φ '' s) ≤
      (Submodule.span ℂ (Φ '' s)).restrictScalars K := Submodule.span_le_restrictScalars K ℂ _
  have h3 := h2 h1
  rw [Submodule.restrictScalars_mem] at h3
  have h4 : Φ '' s = Set.range (fun m : s => (algebraMap K ℂ) ∘ (m : E → K)) := by
    ext y
    simp only [Set.mem_image, Set.mem_range, Subtype.exists, exists_prop]
    constructor
    · rintro ⟨z, hz, rfl⟩; exact ⟨z, hz, rfl⟩
    · rintro ⟨z, hz, rfl⟩; exact ⟨z, hz, rfl⟩
  rw [h4] at h3
  exact h3

theorem exists_finset_separating {V : Type*} [AddCommGroup V] [Module ℂ V]
    [Module.Finite ℂ V] [Module.Free ℂ V]
    {A : Type*} (φ : A → V →ₗ[ℂ] ℂ) (hinj : ∀ x : V, (∀ a : A, φ a x = 0) → x = 0) :
    ∃ s : Set (V →ₗ[ℂ] ℂ), s.Finite ∧ s ⊆ Set.range φ ∧
      ∀ x : V, (∀ ψ ∈ s, ψ x = 0) → x = 0 := by
  obtain ⟨s, hs_sub, hs_span, hs_li⟩ := exists_linearIndependent ℂ (Set.range φ)
  refine ⟨s, hs_li.setFinite, hs_sub, fun x hx => hinj x fun a => ?_⟩
  have ha : φ a ∈ Submodule.span ℂ s := by
    rw [hs_span]; exact Submodule.subset_span (Set.mem_range_self a)
  refine Submodule.span_induction (p := fun ψ _ => ψ x = 0) ?_ ?_ ?_ ?_ ha
  · exact fun ψ hψ => hx ψ hψ
  · simp
  · intro ψ χ _ _ hψ hχ; simp [hψ, hχ]
  · intro r ψ _ hψ; simp [hψ]

theorem main
    {ι : Type*} [Fintype ι] {V : Type*} [AddCommGroup V] [Module ℂ V]
    (b : Module.Basis ι ℂ V) {A : Type*} (φ : A → V →ₗ[ℂ] ℂ)
    (hinj : ∀ x : V, (∀ a : A, φ a x = 0) → x = 0)
    (hφb : ∀ (a : A) (i : ι), φ a (b i) ∈ Set.range ((↑) : ℚ → ℂ))
    (h : V) (hh : ∀ a : A, φ a h ∈ Set.range ((↑) : ℚ → ℂ)) (i : ι) :
    b.repr h i ∈ Set.range ((↑) : ℚ → ℂ) := by
  classical
  haveI : Module.Finite ℂ V := Module.Finite.of_basis b
  haveI : Module.Free ℂ V := Module.Free.of_basis b
  obtain ⟨s, hs_fin, hs_sub, hs_sep⟩ := exists_finset_separating φ hinj
  haveI : Fintype s := hs_fin.fintype

  choose aOf haOf using hs_sub

  choose q hq using hφb
  choose r hr using hh

  let col : ι → s → ℚ := fun i e => q (aOf e.2) i
  let β : s → ℚ := fun e => r (aOf e.2)

  let c : ι → ℂ := b.equivFun h
  have hsum : h = ∑ i, c i • b i := (b.sum_equivFun h).symm
  have hc : ∑ i, c i • ((algebraMap ℚ ℂ) ∘ col i) = (algebraMap ℚ ℂ) ∘ β := by
    funext e
    simp only [Finset.sum_apply, Pi.smul_apply, Function.comp_apply, smul_eq_mul,
      eq_ratCast, col, β, hq, hr]
    rw [haOf e.2]
    conv_rhs => rw [hsum]
    simp [map_sum, map_smul, smul_eq_mul]
  obtain ⟨x, hx⟩ := exists_sum_smul_eq_of_algebraMap col β c hc

  let h' : V := ∑ i, ((x i : ℚ) : ℂ) • b i
  have hval : ∀ e : s, (e : V →ₗ[ℂ] ℂ) h' = (e : V →ₗ[ℂ] ℂ) h := by
    intro e
    have hxe := congrFun hx e
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, col, β] at hxe

    have hxeC : ∑ i, ((x i : ℚ) : ℂ) * (q (aOf e.2) i : ℂ) = (r (aOf e.2) : ℂ) := by
      have := congrArg (fun t : ℚ => (t : ℂ)) hxe
      push_cast at this
      exact this
    simp only [hq, hr] at hxeC
    rw [← haOf e.2]
    simp only [h', map_sum, map_smul, smul_eq_mul]
    exact hxeC
  have heq : h' = h := by
    have h0 : h' - h = 0 := hs_sep _ fun ψ hψ => by
      have := hval ⟨ψ, hψ⟩
      simp [this]
    exact sub_eq_zero.mp h0
  have hcoord : b.repr h i = ((x i : ℚ) : ℂ) := by
    rw [← heq]
    simp [h', map_sum, map_smul, Module.Basis.repr_self, Finsupp.single_apply]
  exact ⟨x i, hcoord.symm⟩

end RatCoords

theorem solution
    {ι : Type*} [Fintype ι] {V : Type*} [AddCommGroup V] [Module ℂ V]
    (b : Module.Basis ι ℂ V) {A : Type*} (φ : A → V →ₗ[ℂ] ℂ)
    (hinj : ∀ x : V, (∀ a : A, φ a x = 0) → x = 0)
    (hφb : ∀ (a : A) (i : ι), φ a (b i) ∈ Set.range ((↑) : ℚ → ℂ))
    (h : V) (hh : ∀ a : A, φ a h ∈ Set.range ((↑) : ℚ → ℂ)) (i : ι) :
    b.repr h i ∈ Set.range ((↑) : ℚ → ℂ) :=
  RatCoords.main b φ hinj hφb h hh i

end S_Module_Basis_repr_mem_range_ratCast_of_forall_dual
end P2MW

-- merged from Theorems/Thm_Module_Basis_repr_mem_range_ratCast_of_forall_dual.lean
section
set_option autoImplicit false

theorem Module.Basis.repr_mem_range_ratCast_of_forall_dual
    {ι : Type*} [Fintype ι] {V : Type*} [AddCommGroup V] [Module ℂ V]
    (b : Module.Basis ι ℂ V) {A : Type*} (φ : A → V →ₗ[ℂ] ℂ)
    (hinj : ∀ x : V, (∀ a : A, φ a x = 0) → x = 0)
    (hφb : ∀ (a : A) (i : ι), φ a (b i) ∈ Set.range ((↑) : ℚ → ℂ))
    (h : V) (hh : ∀ a : A, φ a h ∈ Set.range ((↑) : ℚ → ℂ)) (i : ι) :
    b.repr h i ∈ Set.range ((↑) : ℚ → ℂ) := by p2m_exact_reverting @_root_.P2MW.S_Module_Basis_repr_mem_range_ratCast_of_forall_dual.solution

end
