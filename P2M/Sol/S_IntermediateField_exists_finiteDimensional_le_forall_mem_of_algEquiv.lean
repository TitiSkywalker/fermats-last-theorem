import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_exists_finiteDimensional_le_forall_mem_of_algEquiv

set_option autoImplicit false

open Polynomial

theorem solution
    {F E : Type} [Field F] [Field E] [Algebra F E] (halg : Algebra.IsAlgebraic F E)
    (k₀ : IntermediateField F E) (τ : E ≃ₐ[F] E) (hk₀ : ∀ x : E, x ∈ k₀ → τ x ∈ k₀)
    (K : IntermediateField ↥k₀ E) (hK : FiniteDimensional ↥k₀ ↥K) :
    ∃ K' : IntermediateField ↥k₀ E, FiniteDimensional ↥k₀ ↥K' ∧ K ≤ K' ∧ ∀ x : E, x ∈ K' → τ x ∈ K' := by
  classical
  haveI := halg
  haveI := hK

  let b := Module.finBasis (↥k₀) (↥K)

  let T : Set E := ⋃ i, (minpoly F ((b i : ↥K) : E)).rootSet E
  have hTfin : T.Finite := Set.finite_iUnion (fun i => Polynomial.rootSet_finite _ _)
  haveI : Finite ↥T := hTfin.to_subtype
  have hint : ∀ i, IsIntegral F ((b i : ↥K) : E) := fun i => (Algebra.IsAlgebraic.isAlgebraic _).isIntegral
  have hbT : ∀ i, ((b i : ↥K) : E) ∈ T := by
    intro i
    refine Set.mem_iUnion.mpr ⟨i, ?_⟩
    rw [Polynomial.mem_rootSet]
    exact ⟨minpoly.ne_zero (hint i), minpoly.aeval F _⟩
  have hTτ : ∀ x ∈ T, τ x ∈ T := by
    intro x hx
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hx
    refine Set.mem_iUnion.mpr ⟨i, ?_⟩
    rw [Polynomial.mem_rootSet] at hi ⊢
    refine ⟨hi.1, ?_⟩
    rw [Polynomial.aeval_algHom_apply τ x, hi.2, map_zero]
  have hTint : ∀ x ∈ T, IsIntegral (↥k₀) x := by
    intro x hx
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hx
    rw [Polynomial.mem_rootSet] at hi
    have hF : IsIntegral F x := ⟨minpoly F ((b i : ↥K) : E), minpoly.monic (hint i), hi.2⟩
    exact hF.tower_top

  let K' : IntermediateField (↥k₀) E := IntermediateField.adjoin (↥k₀) T
  refine ⟨K', IntermediateField.finiteDimensional_adjoin hTint, ?_, ?_⟩
  ·
    intro x hx
    have hrepr := b.sum_repr ⟨x, hx⟩
    have hxE : x = ∑ i, ((b.repr ⟨x, hx⟩ i : ↥k₀) : E) * ((b i : ↥K) : E) := by
      have h1 : ((⟨x, hx⟩ : ↥K) : E) = ((∑ i, b.repr ⟨x, hx⟩ i • b i : ↥K) : E) :=
        congrArg (fun z : ↥K => (z : E)) hrepr.symm
      calc x = ((⟨x, hx⟩ : ↥K) : E) := rfl
        _ = ((∑ i, b.repr ⟨x, hx⟩ i • b i : ↥K) : E) := h1
        _ = ∑ i, ((b.repr ⟨x, hx⟩ i : ↥k₀) : E) * ((b i : ↥K) : E) := by
          push_cast
          refine Finset.sum_congr rfl (fun i _ => ?_)
          rw [Algebra.smul_def]
          push_cast
          rfl
    rw [hxE]
    refine K'.sum_mem (fun i _ => K'.mul_mem ?_ ?_)
    · exact K'.algebraMap_mem _
    · exact IntermediateField.subset_adjoin _ _ (hbT i)
  ·
    let K'' : IntermediateField (↥k₀) E :=
      (K'.toSubfield.comap τ.toRingEquiv.toRingHom).toIntermediateField (fun c => by
        show τ (algebraMap (↥k₀) E c) ∈ K'
        exact K'.toSubalgebra.algebraMap_mem' ⟨τ (c : E), hk₀ _ c.2⟩ |> fun h => by simpa using h)
    have hle : K' ≤ K'' := by
      change IntermediateField.adjoin (↥k₀) T ≤ K''
      rw [IntermediateField.adjoin_le_iff]
      intro t ht
      show τ t ∈ K'
      exact IntermediateField.subset_adjoin _ _ (hTτ t ht)
    intro x hx
    exact hle hx

end S_IntermediateField_exists_finiteDimensional_le_forall_mem_of_algEquiv
end P2MW

-- merged from Theorems/Thm_IntermediateField_exists_finiteDimensional_le_forall_mem_of_algEquiv.lean
section
set_option autoImplicit false

theorem IntermediateField.exists_finiteDimensional_le_forall_mem_of_algEquiv
    {F E : Type} [Field F] [Field E] [Algebra F E] (halg : Algebra.IsAlgebraic F E)
    (k₀ : IntermediateField F E) (τ : E ≃ₐ[F] E) (hk₀ : ∀ x : E, x ∈ k₀ → τ x ∈ k₀)
    (K : IntermediateField ↥k₀ E) (hK : FiniteDimensional ↥k₀ ↥K) :
    ∃ K' : IntermediateField ↥k₀ E, FiniteDimensional ↥k₀ ↥K' ∧ K ≤ K' ∧ ∀ x : E, x ∈ K' → τ x ∈ K' := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_exists_finiteDimensional_le_forall_mem_of_algEquiv.solution

end
