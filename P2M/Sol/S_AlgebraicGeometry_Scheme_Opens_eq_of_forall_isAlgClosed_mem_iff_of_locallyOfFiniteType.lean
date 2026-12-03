import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Fiber
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_Opens_eq_of_forall_isAlgClosed_mem_iff_of_locallyOfFiniteType

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace ClopenGC4

theorem exists_point_of_isClosed {k : Type u} [Field k] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of k))
    [LocallyOfFiniteType f] (x : X) (hx : IsClosed ({x} : Set X))
    (K : Type u) [Field K] [IsAlgClosed K] [Algebra k K] :
    ∃ p : Spec (CommRingCat.of K) ⟶ X,
      p ≫ f = Spec.map (CommRingCat.ofHom (algebraMap k K)) ∧ p (IsLocalRing.closedPoint K) = x := by

  have hfin : IsFinite (X.fromSpecResidueField x ≫ f) := by
    rw [isClosed_singleton_iff_isClosedImmersion] at hx
    rw [isFinite_iff_locallyOfFiniteType_of_jacobsonSpace]
    infer_instance
  let φ : CommRingCat.of k ⟶ X.residueField x := Spec.preimage (X.fromSpecResidueField x ≫ f)
  have hφ : Spec.map φ = X.fromSpecResidueField x ≫ f := Spec.map_preimage _
  have hφfin : φ.hom.Finite := by rw [← IsFinite.SpecMap_iff, hφ]; exact hfin
  letI : Algebra k (X.residueField x) := φ.hom.toAlgebra
  haveI : Module.Finite k (X.residueField x) := hφfin
  haveI : Algebra.IsIntegral k (X.residueField x) := Algebra.IsIntegral.of_finite k _
  haveI : Algebra.IsAlgebraic k (X.residueField x) := Algebra.IsIntegral.isAlgebraic
  let ψ : X.residueField x →ₐ[k] K := IsAlgClosed.lift
  refine ⟨Spec.map (CommRingCat.ofHom ψ.toRingHom) ≫ X.fromSpecResidueField x, ?_, ?_⟩
  · rw [Category.assoc, ← hφ, ← Spec.map_comp]
    congr 1
    ext r
    change ψ (φ.hom r) = algebraMap k K r
    exact ψ.commutes r
  · simp only [Scheme.Hom.comp_base, TopCat.comp_app]
    exact Scheme.fromSpecResidueField_apply x _

end ClopenGC4

namespace ClopenGC4

theorem false_of_mem_diff {k : Type u} [Field k] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of k))
    [LocallyOfFiniteType f] (U V : X.Opens)
    (h : ∀ (K : Type u) [Field K] [IsAlgClosed K] (i : k →+* K) (p : Spec (CommRingCat.of K) ⟶ X),
      p ≫ f = Spec.map (CommRingCat.ofHom i) → ∀ y : ↥(Spec (CommRingCat.of K)), (p.base y ∈ U ↔ p.base y ∈ V))
    (hne : ((U : Set X) ∩ (V : Set X)ᶜ).Nonempty) : False := by
  haveI : JacobsonSpace X := LocallyOfFiniteType.jacobsonSpace f
  have hlc : IsLocallyClosed ((U : Set X) ∩ (V : Set X)ᶜ) :=
    U.isOpen.isLocallyClosed.inter V.isOpen.isClosed_compl.isLocallyClosed
  obtain ⟨x, ⟨hxU, hxV⟩, hxcl⟩ := nonempty_inter_closedPoints hne hlc
  obtain ⟨p, hpf, hpx⟩ := exists_point_of_isClosed f x hxcl (AlgebraicClosure k)
  have hiff := h (AlgebraicClosure k) (algebraMap k (AlgebraicClosure k)) p hpf (IsLocalRing.closedPoint _)
  have hpx' : p.base (IsLocalRing.closedPoint (AlgebraicClosure k)) = x := hpx
  rw [hpx'] at hiff
  exact hxV (hiff.mp hxU)

end ClopenGC4

open ClopenGC4 in
theorem solution
    {k : Type u} [Field k] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType f]
    (U V : X.Opens)
    (h : ∀ (K : Type u) [Field K] [IsAlgClosed K] (i : k →+* K) (p : Spec (CommRingCat.of K) ⟶ X),
      p ≫ f = Spec.map (CommRingCat.ofHom i) → ∀ y : ↥(Spec (CommRingCat.of K)), (p.base y ∈ U ↔ p.base y ∈ V)) :
    U = V := by
  ext x
  constructor
  · intro hxU
    by_contra hxV
    exact false_of_mem_diff f U V h ⟨x, hxU, hxV⟩
  · intro hxV
    by_contra hxU
    exact false_of_mem_diff f V U (fun K _ _ i p hp y => (h K i p hp y).symm) ⟨x, hxV, hxU⟩

end S_AlgebraicGeometry_Scheme_Opens_eq_of_forall_isAlgClosed_mem_iff_of_locallyOfFiniteType
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Opens_eq_of_forall_isAlgClosed_mem_iff_of_locallyOfFiniteType.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.Opens.eq_of_forall_isAlgClosed_mem_iff_of_locallyOfFiniteType
    {k : Type u} [Field k] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of k)) [LocallyOfFiniteType f]
    (U V : X.Opens)
    (h : ∀ (K : Type u) [Field K] [IsAlgClosed K] (i : k →+* K) (p : Spec (CommRingCat.of K) ⟶ X),
      p ≫ f = Spec.map (CommRingCat.ofHom i) → ∀ y : ↥(Spec (CommRingCat.of K)), (p.base y ∈ U ↔ p.base y ∈ V)) :
    U = V := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Opens_eq_of_forall_isAlgClosed_mem_iff_of_locallyOfFiniteType.solution

end
