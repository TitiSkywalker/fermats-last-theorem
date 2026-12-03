import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_Opens_morphismProperties_inclusion_comp_of_isClosed

set_option autoImplicit false

p2m_open "AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Opens_morphismProperties_inclusion_comp_of_isClosed.AlgebraicGeometry CategoryTheory"

universe u

namespace AlgebraicGeometry p2m_export "AlgebraicGeometry" "SmoothOfRelativeDimension Scheme.Opens.range_ι QuasiCompact LocallyOfFiniteType Spec Scheme Flat IsSeparated Scheme.Opens" namespace Scheme p2m_export "AlgebraicGeometry.Scheme" "Opens.range_ι Opens" namespace Opens p2m_export "AlgebraicGeometry.Scheme.Opens" "range_ι ι" end AlgebraicGeometry.Scheme.Opens
namespace AlgebraicGeometry.Scheme.Opens
p2m_open_scoped "AlgebraicGeometry AlgebraicGeometry.Scheme AlgebraicGeometry.Scheme.Opens" in

private theorem _root_.AlgebraicGeometry.Scheme.Opens.quasiCompact_ι_of_isClosed {X : Scheme.{u}} (U : X.Opens)
    (hU : IsClosed (U : Set X)) : QuasiCompact U.ι := by
  constructor
  intro V _ hV
  rw [U.ι.isOpenEmbedding.isInducing.isCompact_iff, Set.image_preimage_eq_inter_range, Scheme.Opens.range_ι]
  exact hV.inter_right hU

end AlgebraicGeometry.Scheme.Opens
p2m_export "" "AlgebraicGeometry.Scheme.Opens.quasiCompact_ι_of_isClosed"
theorem solution
    {B : Type u} [CommRing B] {X : Scheme.{u}} (πX : X ⟶ Spec (CommRingCat.of B))
    (U : X.Opens) (hU : IsClosed (U : Set X)) :
    (IsSeparated πX → IsSeparated (U.ι ≫ πX)) ∧ (QuasiCompact πX → QuasiCompact (U.ι ≫ πX)) ∧
      (LocallyOfFiniteType πX → LocallyOfFiniteType (U.ι ≫ πX)) ∧ (Flat πX → Flat (U.ι ≫ πX)) ∧
      (SmoothOfRelativeDimension 1 πX → SmoothOfRelativeDimension 1 (U.ι ≫ πX)) := by
  haveI : QuasiCompact U.ι := U.quasiCompact_ι_of_isClosed hU
  refine ⟨fun _ => inferInstance, fun _ => inferInstance, fun _ => inferInstance, fun _ => inferInstance, fun _ => ?_⟩
  exact inferInstanceAs <| SmoothOfRelativeDimension (0 + 1) (U.ι ≫ πX)

end S_AlgebraicGeometry_Scheme_Opens_morphismProperties_inclusion_comp_of_isClosed
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Opens_morphismProperties_inclusion_comp_of_isClosed.lean
section
set_option autoImplicit false

open AlgebraicGeometry CategoryTheory

universe u

theorem AlgebraicGeometry.Scheme.Opens.morphismProperties_inclusion_comp_of_isClosed
    {B : Type u} [CommRing B] {X : Scheme.{u}} (πX : X ⟶ Spec (CommRingCat.of B))
    (U : X.Opens) (hU : IsClosed (U : Set X)) :
    (IsSeparated πX → IsSeparated (U.ι ≫ πX)) ∧ (QuasiCompact πX → QuasiCompact (U.ι ≫ πX)) ∧
      (LocallyOfFiniteType πX → LocallyOfFiniteType (U.ι ≫ πX)) ∧ (Flat πX → Flat (U.ι ≫ πX)) ∧
      (SmoothOfRelativeDimension 1 πX → SmoothOfRelativeDimension 1 (U.ι ≫ πX)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Opens_morphismProperties_inclusion_comp_of_isClosed.solution

end
