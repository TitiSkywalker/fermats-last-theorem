import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Group.Abelian
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.ZariskisMainTheorem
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
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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

namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_exists_lift_schemeTheoreticImage_of_isReduced

set_option autoImplicit false
set_option maxHeartbeats 800000

universe u

p2m_open "CategoryTheory CategoryTheory.Limits TopologicalSpace AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Hom_exists_lift_schemeTheoreticImage_of_isReduced.AlgebraicGeometry Opposite"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.IdealSheafData.le_ofIdeals_iff Scheme.Hom QuasiCompact Scheme.preimage_basicOpen Scheme Scheme.Hom.imageι Scheme.basicOpen_zero Scheme.IdealSheafData.ker_subschemeι IsClosedImmersion IsReduced eq_zero_of_basicOpen_eq_bot IsClosedImmersion.lift IsClosedImmersion.lift_fac Scheme.Hom.ker_apply Scheme.IdealSheafData.ofIdeals Scheme.IdealSheafData"
p2m_open "AlgebraicGeometry"

namespace Scheme p2m_export "AlgebraicGeometry.Scheme" "IdealSheafData.le_ofIdeals_iff Hom Γ preimage_basicOpen Hom.imageι basicOpen_zero IdealSheafData.ker_subschemeι basicOpen Hom.ker_apply Opens IdealSheafData.ofIdeals IdealSheafData" namespace Hom p2m_export "AlgebraicGeometry.Scheme.Hom" "image app imageι ker preimage_basicOpen ker_apply" end Scheme.Hom
p2m_open_scoped "AlgebraicGeometry.Scheme AlgebraicGeometry.Scheme.Hom" in

theorem Scheme.Hom.basicOpen_inter_closure_range_eq_empty {X Y : Scheme.{u}} (f : X ⟶ Y)
    {U : Y.Opens} (s : Γ(Y, U)) (hs : f.app U s = 0) :
    (Y.basicOpen s : Set Y) ∩ closure (Set.range f.base) = ∅ := by
  have hpre : f ⁻¹ᵁ Y.basicOpen s = ⊥ := by
    rw [Scheme.preimage_basicOpen, hs, Scheme.basicOpen_zero]
  have hdisj : (Y.basicOpen s : Set Y) ∩ Set.range f.base = ∅ := by
    ext y
    simp only [Set.mem_inter_iff, Set.mem_range, Set.mem_empty_iff_false, iff_false, not_and,
      not_exists]
    intro hy x hx
    have : x ∈ f ⁻¹ᵁ Y.basicOpen s := by
      change f.base x ∈ (Y.basicOpen s : Set Y); rw [hx]; exact hy
    rw [hpre] at this
    exact this

  apply Set.eq_empty_iff_forall_notMem.mpr
  rintro y ⟨hy, hyc⟩
  have hopen : IsOpen ((Y.basicOpen s : Set Y)) := (Y.basicOpen s).isOpen
  rw [mem_closure_iff] at hyc
  obtain ⟨z, hz1, hz2⟩ := hyc _ hopen hy
  have : z ∈ (Y.basicOpen s : Set Y) ∩ Set.range f.base := ⟨hz1, hz2⟩
  rw [hdisj] at this
  exact this

p2m_open_scoped "AlgebraicGeometry.Scheme AlgebraicGeometry.Scheme.Hom" in

theorem Scheme.Hom.ker_le_ker_of_range_subset_closure {X Y T : Scheme.{u}} (f : X ⟶ Y) [QuasiCompact f]
    (u : T ⟶ Y) [IsReduced T] (h : Set.range u.base ⊆ closure (Set.range f.base)) :
    f.ker ≤ u.ker := by
  change f.ker ≤ Scheme.IdealSheafData.ofIdeals fun U => RingHom.ker (u.app U).hom
  rw [Scheme.IdealSheafData.le_ofIdeals_iff]
  intro U s hs
  rw [Scheme.Hom.ker_apply] at hs
  change u.app U s = 0
  apply eq_zero_of_basicOpen_eq_bot
  rw [← Scheme.preimage_basicOpen]
  ext1
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro t ht
  have h1 : u.base t ∈ (Y.basicOpen s : Set Y) := ht
  have h2 : u.base t ∈ closure (Set.range f.base) := h ⟨t, rfl⟩
  have := Scheme.Hom.basicOpen_inter_closure_range_eq_empty f s hs
  exact (Set.eq_empty_iff_forall_notMem.mp this) (u.base t) ⟨h1, h2⟩

end AlgebraicGeometry

theorem solution
    {X Y T : Scheme.{u}} (f : X ⟶ Y) [QuasiCompact f] (u : T ⟶ Y) [IsReduced T]
    (h : Set.range u.base ⊆ closure (Set.range f.base)) :
    ∃ v : T ⟶ f.image, v ≫ f.imageι = u := by
  refine ⟨IsClosedImmersion.lift f.imageι u ?_, IsClosedImmersion.lift_fac _ _ _⟩
  rw [Scheme.Hom.imageι, Scheme.IdealSheafData.ker_subschemeι]
  exact Scheme.Hom.ker_le_ker_of_range_subset_closure f u h

end S_AlgebraicGeometry_Scheme_Hom_exists_lift_schemeTheoreticImage_of_isReduced
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_exists_lift_schemeTheoreticImage_of_isReduced.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits TopologicalSpace AlgebraicGeometry Opposite

theorem AlgebraicGeometry.Scheme.Hom.exists_lift_schemeTheoreticImage_of_isReduced
    {X Y T : Scheme.{u}} (f : X ⟶ Y) [QuasiCompact f] (u : T ⟶ Y) [IsReduced T]
    (h : Set.range u.base ⊆ closure (Set.range f.base)) :
    ∃ v : T ⟶ f.image, v ≫ f.imageι = u := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_exists_lift_schemeTheoreticImage_of_isReduced.solution

end
