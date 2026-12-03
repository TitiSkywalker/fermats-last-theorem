import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.RingHom.Unramified
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_FormallyUnramified_eq_of_comp_eq_of_isLocalRing

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {X Y : Scheme.{u}} (f : X ⟶ Y) [FormallyUnramified f] [LocallyOfFiniteType f]
    {O : Type u} [CommRing O] [IsLocalRing O]
    (a b : Spec (CommRingCat.of O) ⟶ X) (hf : a ≫ f = b ≫ f)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of O))
    (ht : IsLocalRing.closedPoint O ∈ Set.range t.base)
    (hab : t ≫ a = t ≫ b) : a = b := by

  set c : Spec (CommRingCat.of O) ⟶ pullback f f := pullback.lift a b hf with hc
  set E := pullback c (pullback.diagonal f)
  have hE : IsOpenImmersion (pullback.fst c (pullback.diagonal f)) := inferInstance

  have htc : t ≫ c = (t ≫ a) ≫ pullback.diagonal f := by
    apply pullback.hom_ext
    · rw [Category.assoc, hc, pullback.lift_fst, Category.assoc, pullback.diagonal_fst, Category.comp_id]
    · rw [Category.assoc, hc, pullback.lift_snd, Category.assoc, pullback.diagonal_snd, Category.comp_id, hab]
  have hrange : Set.range (pullback.fst c (pullback.diagonal f)).base = Set.univ := by
    obtain ⟨t₀, ht₀⟩ := ht
    have hmem : IsLocalRing.closedPoint O ∈ Set.range (pullback.fst c (pullback.diagonal f)).base := by
      refine ⟨(pullback.lift t (t ≫ a) htc).base t₀, ?_⟩
      rw [← Scheme.Hom.comp_apply, pullback.lift_fst, ht₀]
    apply Set.eq_univ_of_forall
    intro x
    exact (IsLocalRing.specializes_closedPoint x).mem_open
      (pullback.fst c (pullback.diagonal f)).isOpenEmbedding.isOpen_range hmem
  have hepi : Epi (pullback.fst c (pullback.diagonal f)).base := by
    rw [TopCat.epi_iff_surjective]
    exact Set.range_eq_univ.mp hrange
  have hiso : IsIso (pullback.fst c (pullback.diagonal f)) := IsOpenImmersion.isIso _

  have hfac : c = (inv (pullback.fst c (pullback.diagonal f)) ≫ pullback.snd c (pullback.diagonal f)) ≫
      pullback.diagonal f := by
    rw [Category.assoc, ← pullback.condition, IsIso.inv_hom_id_assoc]
  have ha : a = inv (pullback.fst c (pullback.diagonal f)) ≫ pullback.snd c (pullback.diagonal f) := by
    have := congrArg (· ≫ pullback.fst f f) hfac
    simp only [hc, pullback.lift_fst, Category.assoc, pullback.diagonal_fst, Category.comp_id] at this
    exact this
  have hb : b = inv (pullback.fst c (pullback.diagonal f)) ≫ pullback.snd c (pullback.diagonal f) := by
    have := congrArg (· ≫ pullback.snd f f) hfac
    simp only [hc, pullback.lift_snd, Category.assoc, pullback.diagonal_snd, Category.comp_id] at this
    exact this
  rw [ha, hb]

end S_AlgebraicGeometry_FormallyUnramified_eq_of_comp_eq_of_isLocalRing
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_FormallyUnramified_eq_of_comp_eq_of_isLocalRing.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.FormallyUnramified.eq_of_comp_eq_of_isLocalRing
    {X Y : Scheme.{u}} (f : X ⟶ Y) [FormallyUnramified f] [LocallyOfFiniteType f]
    {O : Type u} [CommRing O] [IsLocalRing O]
    (a b : Spec (CommRingCat.of O) ⟶ X) (hf : a ≫ f = b ≫ f)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of O))
    (ht : IsLocalRing.closedPoint O ∈ Set.range t.base)
    (hab : t ≫ a = t ≫ b) : a = b := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_FormallyUnramified_eq_of_comp_eq_of_isLocalRing.solution

end
