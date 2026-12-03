import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_adjoin_range_eq_top_and_finiteType_of_forall_existsUnique_comp_eq

set_option autoImplicit false

universe u

theorem solution
    {A₀ : Type u} [CommRing A₀] {A : Type u} [CommRing A] [Algebra A₀ A]
    {B₀ : Type u} [CommRing B₀] [Algebra A₀ B₀] {B : Type u} [CommRing B] [Algebra A B]
    (φ : B₀ →+* B) (hφ : φ.comp (algebraMap A₀ B₀) = (algebraMap A B).comp (algebraMap A₀ A))
    (hUP : ∀ (T : Type u) [CommRing T] [Algebra A T] (g : B₀ →+* T),
        g.comp (algebraMap A₀ B₀) = (algebraMap A T).comp (algebraMap A₀ A) →
        ∃! h : B →ₐ[A] T, h.toRingHom.comp φ = g) :
    Algebra.adjoin A (Set.range φ) = ⊤ ∧ (Algebra.FiniteType A₀ B₀ → Algebra.FiniteType A B) := by
  classical

  have hφ' : ∀ a₀ : A₀, φ (algebraMap A₀ B₀ a₀) = algebraMap A B (algebraMap A₀ A a₀) := fun a₀ =>
    RingHom.congr_fun hφ a₀

  set S : Subalgebra A B := Algebra.adjoin A (Set.range φ) with hS
  have hmemS : ∀ b₀ : B₀, φ b₀ ∈ S := fun b₀ => Algebra.subset_adjoin ⟨b₀, rfl⟩
  let g₀ : B₀ →+* S := φ.codRestrict S hmemS
  have hg₀ : g₀.comp (algebraMap A₀ B₀) = (algebraMap A S).comp (algebraMap A₀ A) := by
    ext a₀
    show φ (algebraMap A₀ B₀ a₀) = algebraMap A B (algebraMap A₀ A a₀)
    exact hφ' a₀
  obtain ⟨h, hh, -⟩ := hUP S g₀ hg₀
  have hgen : S = ⊤ := by

    obtain ⟨k, -, hk⟩ := hUP B φ hφ
    have h1 : (S.val.comp h) = k := hk _ (by
      ext b₀
      show ((h (φ b₀) : S) : B) = φ b₀
      have this : h (φ b₀) = g₀ b₀ := RingHom.congr_fun hh b₀
      rw [this]; rfl)
    have h2 : AlgHom.id A B = k := hk _ (by ext; rfl)
    rw [Algebra.eq_top_iff]
    intro b
    have hb : ((h b : S) : B) = b := by
      show (S.val.comp h) b = b
      rw [h1, ← h2]; rfl
    exact hb ▸ (h b).2
  refine ⟨hgen, ?_⟩

  intro hFT
  obtain ⟨s, hs⟩ := hFT.out
  refine ⟨⟨s.image φ, ?_⟩⟩
  rw [Algebra.eq_top_iff]
  have hsub : Set.range φ ⊆ (Algebra.adjoin A (↑(s.image φ) : Set B) : Subalgebra A B) := by
    rintro _ ⟨b₀, rfl⟩
    have hb₀ : b₀ ∈ Algebra.adjoin A₀ (↑s : Set B₀) := by rw [hs]; trivial
    induction hb₀ using Algebra.adjoin_induction with
    | mem x hx => exact Algebra.subset_adjoin (by simpa using Finset.mem_image_of_mem φ hx)
    | algebraMap a₀ => rw [hφ' a₀]; exact Subalgebra.algebraMap_mem _ _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy
  intro b
  have hbS : b ∈ S := by rw [hgen]; exact Algebra.mem_top
  exact Algebra.adjoin_le hsub hbS

end S_Algebra_adjoin_range_eq_top_and_finiteType_of_forall_existsUnique_comp_eq
end P2MW

-- merged from Theorems/Thm_Algebra_adjoin_range_eq_top_and_finiteType_of_forall_existsUnique_comp_eq.lean
section
set_option autoImplicit false

universe u

theorem Algebra.adjoin_range_eq_top_and_finiteType_of_forall_existsUnique_comp_eq
    {A₀ : Type u} [CommRing A₀] {A : Type u} [CommRing A] [Algebra A₀ A]
    {B₀ : Type u} [CommRing B₀] [Algebra A₀ B₀] {B : Type u} [CommRing B] [Algebra A B]
    (φ : B₀ →+* B) (hφ : φ.comp (algebraMap A₀ B₀) = (algebraMap A B).comp (algebraMap A₀ A))
    (hUP : ∀ (T : Type u) [CommRing T] [Algebra A T] (g : B₀ →+* T),
        g.comp (algebraMap A₀ B₀) = (algebraMap A T).comp (algebraMap A₀ A) →
        ∃! h : B →ₐ[A] T, h.toRingHom.comp φ = g) :
    Algebra.adjoin A (Set.range φ) = ⊤ ∧ (Algebra.FiniteType A₀ B₀ → Algebra.FiniteType A B) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_adjoin_range_eq_top_and_finiteType_of_forall_existsUnique_comp_eq.solution

end
