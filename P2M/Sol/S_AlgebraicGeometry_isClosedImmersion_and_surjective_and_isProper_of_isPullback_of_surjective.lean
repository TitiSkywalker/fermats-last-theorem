import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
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
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isClosedImmersion_and_surjective_and_isProper_of_isPullback_of_surjective

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace ThickeningTransferBody

variable {S S₀ X X₀ : Scheme.{u}} (i : S₀ ⟶ S) {f : X ⟶ S} {f₀ : X₀ ⟶ S₀} {g : X₀ ⟶ X}

theorem isClosedImmersion_of_isPullback [IsClosedImmersion i] (hg : IsPullback g f₀ f i) :
    IsClosedImmersion g :=
  MorphismProperty.of_isPullback (P := @IsClosedImmersion) hg.flip inferInstance

theorem surjective_of_isPullback [Surjective i] (hg : IsPullback g f₀ f i) : Surjective g :=
  MorphismProperty.of_isPullback (P := @Surjective) hg.flip inferInstance

variable [IsClosedImmersion i] [Surjective i]

theorem universallyClosed_of_isPullback (hg : IsPullback g f₀ f i) [UniversallyClosed f₀] :
    UniversallyClosed f := by
  haveI : Surjective g := surjective_of_isPullback i hg
  haveI : UniversallyClosed (g ≫ f) := by rw [hg.w]; infer_instance
  exact UniversallyClosed.of_comp_surjective g f

theorem isSeparated_of_isPullback (hg : IsPullback g f₀ f i) [IsSeparated f₀] : IsSeparated f := by
  haveI : Surjective g := surjective_of_isPullback i hg
  haveI : IsClosedImmersion g := isClosedImmersion_of_isPullback i hg

  have e₁ : f₀ ≫ i = g ≫ f := hg.w.symm
  let k : pullback (f₀ ≫ i) (f₀ ≫ i) ⟶ pullback f f :=
    pullback.map (f₀ ≫ i) (f₀ ≫ i) f f g g (𝟙 S) ((Category.comp_id _).trans e₁) ((Category.comp_id _).trans e₁)
  have hk : IsClosedImmersion k :=
    MorphismProperty.pullbackMap (P := @IsClosedImmersion) ‹IsClosedImmersion g› ‹IsClosedImmersion g› e₁ e₁
  have hΔ₀ : IsClosedImmersion (pullback.diagonal (f₀ ≫ i)) := inferInstance
  have hcomp : g ≫ pullback.diagonal f = pullback.diagonal (f₀ ≫ i) ≫ k := by
    apply pullback.hom_ext
    · simp only [k, Category.assoc, pullback.lift_fst, pullback.diagonal_fst_assoc, pullback.diagonal_fst]
      rfl
    · simp only [k, Category.assoc, pullback.lift_snd, pullback.diagonal_snd_assoc, pullback.diagonal_snd]
      rfl
  have hclosedcomp : IsClosedImmersion (pullback.diagonal (f₀ ≫ i) ≫ k) := inferInstance
  have hrange : Set.range (pullback.diagonal f).base = Set.range (pullback.diagonal (f₀ ≫ i) ≫ k).base := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      obtain ⟨y₀, rfl⟩ := g.surjective y
      refine ⟨y₀, ?_⟩
      change (pullback.diagonal (f₀ ≫ i) ≫ k) y₀ = (g ≫ pullback.diagonal f) y₀
      rw [hcomp]
    · rintro ⟨y₀, rfl⟩
      refine ⟨g.base y₀, ?_⟩
      change (g ≫ pullback.diagonal f) y₀ = (pullback.diagonal (f₀ ≫ i) ≫ k) y₀
      rw [hcomp]
  have hclosed : IsClosed (Set.range (pullback.diagonal f).base) := by
    rw [hrange]
    exact hclosedcomp.isClosedEmbedding.isClosed_range
  exact ⟨IsClosedImmersion.of_isPreimmersion _ hclosed⟩

theorem isProper_of_isPullback (hg : IsPullback g f₀ f i) [IsProper f₀] [LocallyOfFiniteType f] :
    IsProper f := by
  haveI := isSeparated_of_isPullback i hg
  haveI := universallyClosed_of_isPullback i hg
  exact (isProper_iff f).mpr ⟨‹_›, ‹_›, ‹_›⟩

end ThickeningTransferBody

theorem solution
    {S S₀ X X₀ : Scheme.{u}} (i : S₀ ⟶ S) [IsClosedImmersion i] [Surjective i]
    {f : X ⟶ S} {f₀ : X₀ ⟶ S₀} {g : X₀ ⟶ X} (hg : IsPullback g f₀ f i) :
    IsClosedImmersion g ∧ Surjective g ∧ (IsSeparated f₀ → IsSeparated f) ∧
      (UniversallyClosed f₀ → UniversallyClosed f) ∧
      (IsProper f₀ → LocallyOfFiniteType f → IsProper f) :=
  ⟨ThickeningTransferBody.isClosedImmersion_of_isPullback i hg,
    ThickeningTransferBody.surjective_of_isPullback i hg,
    fun _ => ThickeningTransferBody.isSeparated_of_isPullback i hg,
    fun _ => ThickeningTransferBody.universallyClosed_of_isPullback i hg,
    fun _ _ => ThickeningTransferBody.isProper_of_isPullback i hg⟩

end S_AlgebraicGeometry_isClosedImmersion_and_surjective_and_isProper_of_isPullback_of_surjective
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isClosedImmersion_and_surjective_and_isProper_of_isPullback_of_surjective.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isClosedImmersion_and_surjective_and_isProper_of_isPullback_of_surjective
    {S S₀ X X₀ : Scheme.{u}} (i : S₀ ⟶ S) [IsClosedImmersion i] [Surjective i]
    {f : X ⟶ S} {f₀ : X₀ ⟶ S₀} {g : X₀ ⟶ X} (hg : IsPullback g f₀ f i) :
    IsClosedImmersion g ∧ Surjective g ∧ (IsSeparated f₀ → IsSeparated f) ∧
      (UniversallyClosed f₀ → UniversallyClosed f) ∧
      (IsProper f₀ → LocallyOfFiniteType f → IsProper f) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isClosedImmersion_and_surjective_and_isProper_of_isPullback_of_surjective.solution

end
