import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Finite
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_map_germ_ker_ideal_eq_ker_stalkMap

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace PtGerm

theorem map_germ_ker_ideal_eq_ker_stalkMap {X Y : Scheme.{u}} (σ : Y ⟶ X) [IsClosedImmersion σ] (y : Y)
    (U : X.affineOpens) (hx : σ.base y ∈ (U : X.Opens)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) (σ.base y) hx).hom (σ.ker.ideal U) = RingHom.ker (σ.stalkMap y).hom := by
  classical
  have hU : IsAffineOpen (U : X.Opens) := U.2
  have hV : IsAffineOpen (σ ⁻¹ᵁ (U : X.Opens)) := hU.preimage σ
  have hy : y ∈ σ ⁻¹ᵁ (U : X.Opens) := hx

  letI algX := X.presheaf.algebra_section_stalk (⟨σ.base y, hx⟩ : (U : X.Opens))
  haveI locX := hU.isLocalization_stalk ⟨σ.base y, hx⟩
  letI algY := Y.presheaf.algebra_section_stalk (⟨y, hy⟩ : σ ⁻¹ᵁ (U : X.Opens))
  haveI locY := hV.isLocalization_stalk ⟨y, hy⟩
  set φ := (σ.app (U : X.Opens)).hom with hφ
  have hφsurj : Function.Surjective φ := σ.app_surjective U hU
  have hker : σ.ker.ideal U = RingHom.ker φ := Scheme.Hom.ker_apply σ U

  have hcomm : ∀ a : Γ(X, U), (σ.stalkMap y).hom (algebraMap Γ(X, U) (X.presheaf.stalk (σ.base y)) a) =
      algebraMap Γ(Y, σ ⁻¹ᵁ (U : X.Opens)) (Y.presheaf.stalk y) (φ a) := by
    intro a
    exact Scheme.Hom.germ_stalkMap_apply σ (U : X.Opens) y hy a

  have happ : σ.appLE (U : X.Opens) (σ ⁻¹ᵁ (U : X.Opens)) le_rfl = σ.app (U : X.Opens) :=
    (Scheme.Hom.app_eq_appLE σ).symm
  have hcomap : (hV.primeIdealOf ⟨y, hy⟩).comap φ = hU.primeIdealOf ⟨σ.base y, hx⟩ := by
    have := IsAffineOpen.comap_primeIdealOf_appLE (f := σ) (U : X.Opens) hU (σ ⁻¹ᵁ (U : X.Opens)) hV le_rfl hy
    rwa [happ] at this
  apply le_antisymm
  ·
    rw [Ideal.map_le_iff_le_comap]
    intro a ha
    rw [hker] at ha
    rw [Ideal.mem_comap, RingHom.mem_ker]
    change (σ.stalkMap y).hom (algebraMap Γ(X, U) (X.presheaf.stalk (σ.base y)) a) = 0
    rw [hcomm, RingHom.mem_ker.mp ha, map_zero]
  ·
    intro s hs
    rw [RingHom.mem_ker] at hs
    obtain ⟨⟨a, t⟩, hat⟩ := IsLocalization.mk'_surjective (hU.primeIdealOf ⟨σ.base y, hx⟩).asIdeal.primeCompl s
    simp only at hat
    subst hat

    have h1 : (σ.stalkMap y).hom (IsLocalization.mk' (X.presheaf.stalk (σ.base y)) a t) *
        (σ.stalkMap y).hom (algebraMap Γ(X, U) (X.presheaf.stalk (σ.base y)) (t : Γ(X, U))) =
        algebraMap Γ(Y, σ ⁻¹ᵁ (U : X.Opens)) (Y.presheaf.stalk y) (φ a) := by
      rw [← map_mul, IsLocalization.mk'_spec, hcomm]
    rw [hs, zero_mul] at h1
    have h2 : algebraMap Γ(Y, σ ⁻¹ᵁ (U : X.Opens)) (Y.presheaf.stalk y) (φ a) = 0 := h1.symm
    rw [IsLocalization.map_eq_zero_iff (hV.primeIdealOf ⟨y, hy⟩).asIdeal.primeCompl] at h2
    obtain ⟨⟨u, hu⟩, hua⟩ := h2
    obtain ⟨r, rfl⟩ := hφsurj u

    have hr : r ∈ (hU.primeIdealOf ⟨σ.base y, hx⟩).asIdeal.primeCompl := by
      intro hr'
      apply hu
      rw [← hcomap] at hr'
      exact hr'
    have hra : a * r ∈ σ.ker.ideal U := by
      rw [hker, RingHom.mem_ker, map_mul, mul_comm]
      exact hua

    rw [← IsLocalization.mk'_cancel a t ⟨r, hr⟩, IsLocalization.mk'_eq_mul_mk'_one]
    exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ hra)

end PtGerm

theorem solution {X Y : Scheme.{u}} (σ : Y ⟶ X) [IsClosedImmersion σ]
    (y : Y) (U : X.affineOpens) (hx : σ.base y ∈ (U : X.Opens)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) (σ.base y) hx).hom (σ.ker.ideal U) = RingHom.ker (σ.stalkMap y).hom :=
  PtGerm.map_germ_ker_ideal_eq_ker_stalkMap σ y U hx

end S_AlgebraicGeometry_Scheme_Hom_map_germ_ker_ideal_eq_ker_stalkMap
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_map_germ_ker_ideal_eq_ker_stalkMap.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

theorem AlgebraicGeometry.Scheme.Hom.map_germ_ker_ideal_eq_ker_stalkMap {X Y : Scheme.{u}} (σ : Y ⟶ X) [IsClosedImmersion σ]
    (y : Y) (U : X.affineOpens) (hx : σ.base y ∈ (U : X.Opens)) :
    Ideal.map (X.presheaf.germ (U : X.Opens) (σ.base y) hx).hom (σ.ker.ideal U) = RingHom.ker (σ.stalkMap y).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_map_germ_ker_ideal_eq_ker_stalkMap.solution

end
