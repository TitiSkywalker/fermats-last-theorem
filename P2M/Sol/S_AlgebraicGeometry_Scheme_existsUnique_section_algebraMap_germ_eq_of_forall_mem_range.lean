import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_existsUnique_section_algebraMap_germ_eq_of_forall_mem_range

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Opposite

namespace KLiftAux

variable {X : Scheme.{u}} [IsIntegral X]

theorem algebraMap_germ (W : X.Opens) (t : Γ(X, W)) (x : X) (hx : x ∈ W) :
    algebraMap (X.presheaf.stalk x) X.functionField (X.presheaf.germ W x hx t) =
      X.presheaf.germ W (genericPoint X)
        (((genericPoint_spec X).specializes (Set.mem_univ x)).mem_open W.isOpen hx) t := by
  change (X.presheaf.germ W x hx ≫ X.presheaf.stalkSpecializes
      ((genericPoint_spec X).specializes (Set.mem_univ x))) t = _
  rw [TopCat.Presheaf.germ_stalkSpecializes]

theorem algebraMap_germ_eq (W : X.Opens) (t : Γ(X, W)) (x y : X) (hx : x ∈ W) (hy : y ∈ W) :
    algebraMap (X.presheaf.stalk x) X.functionField (X.presheaf.germ W x hx t) =
      algebraMap (X.presheaf.stalk y) X.functionField (X.presheaf.germ W y hy t) := by
  rw [algebraMap_germ, algebraMap_germ]

theorem section_eq_of_algebraMap_germ_eq (W : X.Opens) (t t' : Γ(X, W)) (x : X) (hx : x ∈ W)
    (h : algebraMap (X.presheaf.stalk x) X.functionField (X.presheaf.germ W x hx t) =
      algebraMap (X.presheaf.stalk x) X.functionField (X.presheaf.germ W x hx t')) : t = t' := by
  haveI : Nonempty W := ⟨⟨x, hx⟩⟩
  apply X.germToFunctionField_injective W
  rw [algebraMap_germ, algebraMap_germ] at h
  exact h

omit [IsIntegral X] in

theorem section_eq_of_isEmpty (W : X.Opens) (hW : ∀ x : X, x ∉ W) (t t' : Γ(X, W)) : t = t' :=
  X.sheaf.eq_of_locally_eq' (fun i : PEmpty.{u + 1} => (⊥ : X.Opens)) W (fun i => i.elim)
    (fun x hx => (hW x hx).elim) t t' (fun i => i.elim)

theorem exists_section_algebraMap_germ_eq (W : X.Opens) (s : X.functionField)
    (hs : ∀ x ∈ W, s ∈ (algebraMap (X.presheaf.stalk x) X.functionField).range) :
    ∃ u : Γ(X, W), ∀ (x : X) (hx : x ∈ W),
      algebraMap (X.presheaf.stalk x) X.functionField (X.presheaf.germ W x hx u) = s := by
  classical
  have loc : ∀ x : W, ∃ (V : X.Opens) (hxV : (x : X) ∈ V) (_ : V ≤ W) (t : Γ(X, V)),
      algebraMap (X.presheaf.stalk (x : X)) X.functionField (X.presheaf.germ V x hxV t) = s := by
    intro x
    obtain ⟨sx, hsx⟩ := hs x.1 x.2
    obtain ⟨V, hxV, t, ht⟩ := X.presheaf.exists_germ_eq sx
    refine ⟨V ⊓ W, ⟨hxV, x.2⟩, inf_le_right, X.presheaf.map (homOfLE inf_le_left).op t, ?_⟩
    rw [TopCat.Presheaf.germ_res_apply, ht, hsx]
  choose V hxV hVW t ht using loc

  have hcompat : TopCat.Presheaf.IsCompatible X.presheaf V t := by
    intro i j
    by_cases hne : ∃ z : X, z ∈ V i ⊓ V j
    · obtain ⟨z, hz⟩ := hne
      apply section_eq_of_algebraMap_germ_eq (V i ⊓ V j) _ _ z hz
      rw [TopCat.Presheaf.germ_res_apply, TopCat.Presheaf.germ_res_apply,
        algebraMap_germ_eq (V i) (t i) z i hz.1 (hxV i), ht i,
        algebraMap_germ_eq (V j) (t j) z j hz.2 (hxV j), ht j]
    · push Not at hne
      exact section_eq_of_isEmpty _ (fun z hz => hne z hz) _ _
  obtain ⟨uW, huW, -⟩ := X.sheaf.existsUnique_gluing' V W (fun i => homOfLE (hVW i))
    (fun x hx => Opens.mem_iSup.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩) t hcompat
  refine ⟨uW, fun x hx => ?_⟩
  have h1 : X.presheaf.map (homOfLE (hVW ⟨x, hx⟩)).op uW = t ⟨x, hx⟩ := huW ⟨x, hx⟩
  have h2 := ht ⟨x, hx⟩
  rw [← h1, TopCat.Presheaf.germ_res_apply] at h2
  exact h2

end KLiftAux

theorem solution
    {X : Scheme.{u}} [IsIntegral X] (W : X.Opens) (s : X.functionField)
    (hs : ∀ x ∈ W, s ∈ (algebraMap (X.presheaf.stalk x) X.functionField).range) :
    ∃! u : Γ(X, W), ∀ (x : X) (hx : x ∈ W),
      algebraMap (X.presheaf.stalk x) X.functionField (X.presheaf.germ W x hx u) = s := by
  obtain ⟨u, hu⟩ := KLiftAux.exists_section_algebraMap_germ_eq W s hs
  refine ⟨u, hu, fun u' hu' => ?_⟩
  by_cases hne : ∃ x : X, x ∈ W
  · obtain ⟨x, hx⟩ := hne
    exact KLiftAux.section_eq_of_algebraMap_germ_eq W u' u x hx (by rw [hu x hx, hu' x hx])
  · push Not at hne
    exact KLiftAux.section_eq_of_isEmpty W hne u' u

end S_AlgebraicGeometry_Scheme_existsUnique_section_algebraMap_germ_eq_of_forall_mem_range
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_existsUnique_section_algebraMap_germ_eq_of_forall_mem_range.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Opposite

theorem AlgebraicGeometry.Scheme.existsUnique_section_algebraMap_germ_eq_of_forall_mem_range
    {X : Scheme.{u}} [IsIntegral X] (W : X.Opens) (s : X.functionField)
    (hs : ∀ x ∈ W, s ∈ (algebraMap (X.presheaf.stalk x) X.functionField).range) :
    ∃! u : Γ(X, W), ∀ (x : X) (hx : x ∈ W),
      algebraMap (X.presheaf.stalk x) X.functionField (X.presheaf.germ W x hx u) = s := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_existsUnique_section_algebraMap_germ_eq_of_forall_mem_range.solution

end
