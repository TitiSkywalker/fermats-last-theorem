import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Affine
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.IsIso
import Mathlib.AlgebraicGeometry.Morphisms.QuasiSeparated
import Mathlib.AlgebraicGeometry.PullbackCarrier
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
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isAffineOpen_of_isAffineOpen_preimage_of_app_surjective_of_mul_eq_zero

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace AffineFromLift15

theorem mul_self_eq_zero_of_app_eq_zero {X X' : Scheme.{u}} (i : X ⟶ X')
    (hsq : ∀ (V : X'.Opens), IsAffineOpen V → ∀ a b : Γ(X', V),
      (i.app V).hom a = 0 → (i.app V).hom b = 0 → a * b = 0)
    {U : X'.Opens} (ε : Γ(X', U)) (hε : (i.app U).hom ε = 0) : ε * ε = 0 := by
  apply X'.IsSheaf.section_ext
  intro y hy
  obtain ⟨_, ⟨V, hV, rfl⟩, hyV, hVU⟩ := X'.isBasis_affineOpens.exists_subset_of_mem_open hy U.2
  refine ⟨V, hVU, hyV, ?_⟩
  have hres : (i.app V).hom ((X'.presheaf.map (homOfLE hVU).op) ε) = 0 := by
    change (X'.presheaf.map (homOfLE hVU).op ≫ i.app V) ε = 0
    rw [i.naturality, CommRingCat.comp_apply]
    change (X.presheaf.map _) ((i.app U).hom ε) = 0
    rw [hε, map_zero]
  rw [map_mul, map_zero]
  exact hsq V hV _ _ hres hres

end AffineFromLift15

open AffineFromLift15 in
theorem solution
    {X X' : Scheme.{u}} (i : X ⟶ X') [Surjective i]
    (hsq : ∀ (V : X'.Opens), IsAffineOpen V → ∀ a b : Γ(X', V), (i.app V).hom a = 0 → (i.app V).hom b = 0 → a * b = 0)
    (U : X'.Opens) (hU : IsAffineOpen (i ⁻¹ᵁ U)) (hsurj : Function.Surjective (i.app U).hom) : IsAffineOpen U := by

  let t : Set Γ(X', U) := {g | IsAffineOpen (X'.basicOpen g)}
  refine isAffineOpen_of_isAffineOpen_basicOpen U t ?_ (fun g hg => hg)

  have hcover : Ideal.span ((i.app U).hom '' t) = ⊤ := by
    rw [← hU.self_le_iSup_basicOpen_iff]
    intro x hx
    have hix : i x ∈ U := hx
    obtain ⟨_, ⟨V, hV, rfl⟩, hxV, hVU⟩ := X'.isBasis_affineOpens.exists_subset_of_mem_open hix U.2
    obtain ⟨f, hfV, hxf⟩ := hU.exists_basicOpen_le (V := i ⁻¹ᵁ V) ⟨x, hxV⟩ hx
    obtain ⟨g, rfl⟩ := hsurj f

    have hgV : X'.basicOpen g ≤ V := by
      intro y hy
      obtain ⟨x', rfl⟩ := i.surjective y
      have hx' : x' ∈ i ⁻¹ᵁ X'.basicOpen g := hy
      rw [Scheme.preimage_basicOpen] at hx'
      exact hfV hx'

    have hgt : g ∈ t := by
      show IsAffineOpen (X'.basicOpen g)
      rw [← inf_eq_right.mpr hgV, ← X'.basicOpen_res g (homOfLE hVU).op]
      exact hV.basicOpen _
    exact TopologicalSpace.Opens.mem_iSup.mpr ⟨⟨(i.app U).hom g, g, hgt, rfl⟩, hxf⟩

  have h1 : (1 : Γ(X, i ⁻¹ᵁ U)) ∈ Ideal.map (i.app U).hom (Ideal.span t) := by
    rw [Ideal.map_span, hcover]
    trivial
  obtain ⟨j, hj, hj1⟩ := (Ideal.mem_map_iff_of_surjective (i.app U).hom hsurj).mp h1
  have hε : (i.app U).hom (j - 1) = 0 := by rw [map_sub, hj1, map_one, sub_self]
  have hnil : IsNilpotent (j - 1) :=
    ⟨2, by rw [pow_two]; exact mul_self_eq_zero_of_app_eq_zero i hsq (j - 1) hε⟩
  have hunit : IsUnit j := by
    have h := hnil.isUnit_one_add
    have e : (1 : Γ(X', U)) + (j - 1) = j := by ring
    rwa [e] at h
  exact Ideal.eq_top_of_isUnit_mem _ hj hunit

end S_AlgebraicGeometry_isAffineOpen_of_isAffineOpen_preimage_of_app_surjective_of_mul_eq_zero
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isAffineOpen_of_isAffineOpen_preimage_of_app_surjective_of_mul_eq_zero.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isAffineOpen_of_isAffineOpen_preimage_of_app_surjective_of_mul_eq_zero
    {X X' : Scheme.{u}} (i : X ⟶ X') [Surjective i]
    (hsq : ∀ (V : X'.Opens), IsAffineOpen V → ∀ a b : Γ(X', V), (i.app V).hom a = 0 → (i.app V).hom b = 0 → a * b = 0)
    (U : X'.Opens) (hU : IsAffineOpen (i ⁻¹ᵁ U)) (hsurj : Function.Surjective (i.app U).hom) : IsAffineOpen U := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isAffineOpen_of_isAffineOpen_preimage_of_app_surjective_of_mul_eq_zero.solution

end
