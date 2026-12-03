import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_ringEquiv_comap_of_range_eq_inter

set_option autoImplicit false

theorem solution
    {F L : Type*} [Field F] [Field L] [Algebra F L]
    (k₀ : IntermediateField F L) (A : ValuationSubring L)
    (A₀ : Type*) [CommRing A₀] (ι : A₀ →+* ↥A) (hι : Function.Injective ι)
    (hιK₀ : Set.range (fun a : A₀ => ((ι a : ↥A) : L)) = (A : Set L) ∩ (k₀ : Set L)) :
    ∃ e : A₀ ≃+* ↥(A.comap (algebraMap ↥k₀ L)),
      ∀ a : A₀, algebraMap ↥k₀ L ((e a : ↥(A.comap (algebraMap ↥k₀ L))) : ↥k₀) = ((ι a : ↥A) : L) := by
  classical
  have hk : ∀ a : A₀, ((ι a : ↥A) : L) ∈ (k₀ : Set L) := fun a =>
    (hιK₀ ▸ (Set.mem_range_self a : ((ι a : ↥A) : L) ∈ Set.range (fun a : A₀ => ((ι a : ↥A) : L)))).2
  have hA : ∀ a : A₀, ((ι a : ↥A) : L) ∈ A := fun a => (ι a).2
  let f : A₀ →+* ↥(A.comap (algebraMap ↥k₀ L)) :=
    { toFun := fun a => ⟨⟨((ι a : ↥A) : L), hk a⟩, show algebraMap ↥k₀ L ⟨((ι a : ↥A) : L), hk a⟩ ∈ A from hA a⟩
      map_one' := by apply Subtype.ext; apply Subtype.ext; simp
      map_mul' := fun a b => by apply Subtype.ext; apply Subtype.ext; simp
      map_zero' := by apply Subtype.ext; apply Subtype.ext; simp
      map_add' := fun a b => by apply Subtype.ext; apply Subtype.ext; simp }
  have hf : ∀ a : A₀, (((f a : ↥(A.comap (algebraMap ↥k₀ L))) : ↥k₀) : L) = ((ι a : ↥A) : L) := fun _ => rfl
  have hinj : Function.Injective f := by
    intro a b h
    apply hι
    apply Subtype.ext
    have h' : (((f a : ↥(A.comap (algebraMap ↥k₀ L))) : ↥k₀) : L) = (((f b : ↥(A.comap (algebraMap ↥k₀ L))) : ↥k₀) : L) :=
      congrArg (fun z : ↥(A.comap (algebraMap ↥k₀ L)) => ((z : ↥k₀) : L)) h
    rwa [hf, hf] at h'
  have hsurj : Function.Surjective f := by
    intro x
    have hx : ((x : ↥k₀) : L) ∈ (A : Set L) ∩ (k₀ : Set L) := ⟨x.2, (x : ↥k₀).2⟩
    rw [← hιK₀] at hx
    obtain ⟨a, ha⟩ := hx
    refine ⟨a, Subtype.ext (Subtype.ext ?_)⟩
    exact ha
  exact ⟨RingEquiv.ofBijective f ⟨hinj, hsurj⟩, fun a => hf a⟩

end S_ValuationSubring_exists_ringEquiv_comap_of_range_eq_inter
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_ringEquiv_comap_of_range_eq_inter.lean
section
set_option autoImplicit false

theorem ValuationSubring.exists_ringEquiv_comap_of_range_eq_inter
    {F L : Type*} [Field F] [Field L] [Algebra F L]
    (k₀ : IntermediateField F L) (A : ValuationSubring L)
    (A₀ : Type*) [CommRing A₀] (ι : A₀ →+* ↥A) (hι : Function.Injective ι)
    (hιK₀ : Set.range (fun a : A₀ => ((ι a : ↥A) : L)) = (A : Set L) ∩ (k₀ : Set L)) :
    ∃ e : A₀ ≃+* ↥(A.comap (algebraMap ↥k₀ L)),
      ∀ a : A₀, algebraMap ↥k₀ L ((e a : ↥(A.comap (algebraMap ↥k₀ L))) : ↥k₀) = ((ι a : ↥A) : L) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_ringEquiv_comap_of_range_eq_inter.solution

end
