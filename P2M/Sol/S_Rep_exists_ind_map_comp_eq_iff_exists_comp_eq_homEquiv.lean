import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Induced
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv

set_option autoImplicit false
open CategoryTheory

theorem solution
    {G : Type} [Group G] (H : Subgroup G) {R₀ P₀ : Rep ℤ ↥H} (f₀ : R₀ ⟶ P₀) (C : Rep ℤ G)
    (φ : (Rep.indFunctor ℤ H.subtype).obj R₀ ⟶ C) :
    (∃ χ : (Rep.indFunctor ℤ H.subtype).obj P₀ ⟶ C, (Rep.indFunctor ℤ H.subtype).map f₀ ≫ χ = φ) ↔
      ∃ χ₀ : P₀ ⟶ Rep.res H.subtype C, f₀ ≫ χ₀ = (Rep.indResAdjunction ℤ H.subtype).homEquiv R₀ C φ := by
  constructor
  · rintro ⟨χ, rfl⟩
    exact ⟨(Rep.indResAdjunction ℤ H.subtype).homEquiv P₀ C χ,
      ((Rep.indResAdjunction ℤ H.subtype).homEquiv_naturality_left f₀ χ).symm⟩
  · rintro ⟨χ₀, h⟩
    refine ⟨((Rep.indResAdjunction ℤ H.subtype).homEquiv P₀ C).symm χ₀, ?_⟩
    apply ((Rep.indResAdjunction ℤ H.subtype).homEquiv R₀ C).injective
    rw [Adjunction.homEquiv_naturality_left, Equiv.apply_symm_apply, h]

end S_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv
end P2MW

-- merged from Theorems/Thm_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv.lean
section
set_option autoImplicit false
open CategoryTheory

theorem Rep.exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv
    {G : Type} [Group G] (H : Subgroup G) {R₀ P₀ : Rep ℤ ↥H} (f₀ : R₀ ⟶ P₀) (C : Rep ℤ G)
    (φ : (Rep.indFunctor ℤ H.subtype).obj R₀ ⟶ C) :
    (∃ χ : (Rep.indFunctor ℤ H.subtype).obj P₀ ⟶ C, (Rep.indFunctor ℤ H.subtype).map f₀ ≫ χ = φ) ↔
      ∃ χ₀ : P₀ ⟶ Rep.res H.subtype C, f₀ ≫ χ₀ = (Rep.indResAdjunction ℤ H.subtype).homEquiv R₀ C φ := by p2m_exact_reverting @_root_.P2MW.S_Rep_exists_ind_map_comp_eq_iff_exists_comp_eq_homEquiv.solution

end
