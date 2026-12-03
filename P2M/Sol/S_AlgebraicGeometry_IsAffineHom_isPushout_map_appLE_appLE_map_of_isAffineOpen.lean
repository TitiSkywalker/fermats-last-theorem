import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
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
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.ChosenPullback
import Mathlib.CategoryTheory.Sites.Descent.DescentData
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
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_IsAffineHom_isPushout_map_appLE_appLE_map_of_isAffineOpen

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace Ws23C4

theorem main
    {V W : Scheme.{u}} (γ : W ⟶ V) [IsAffineHom γ] {U U' : V.Opens}
    (hU : IsAffineOpen U) (hU' : IsAffineOpen U') (h : U ≤ U') :
    IsPushout (V.presheaf.map (homOfLE h).op) (γ.appLE U' (γ ⁻¹ᵁ U') le_rfl)
      (γ.appLE U (γ ⁻¹ᵁ U) le_rfl) (W.presheaf.map (homOfLE (γ.preimage_mono h)).op) := by
  have H : IsPullback γ (𝟙 W) (𝟙 V) γ := IsPullback.of_vert_isIso ⟨by simp⟩
  have hUST : γ ⁻¹ᵁ U' ≤ γ ⁻¹ᵁ U' := le_rfl
  have hUSX : U ≤ (𝟙 V) ⁻¹ᵁ U' := h
  have hUY : γ ⁻¹ᵁ U = γ ⁻¹ᵁ U ⊓ (𝟙 W) ⁻¹ᵁ (γ ⁻¹ᵁ U') :=
    (inf_eq_left.mpr (γ.preimage_mono h)).symm
  have key := (isIso_pushoutSection_iff H hUST hUSX hUY).mp
    (isIso_pushoutSection_of_isAffineOpen H hUST hUSX hUY hU' (hU'.preimage γ) hU)
  have e1 : (𝟙 V : V ⟶ V).appLE U' U hUSX = V.presheaf.map (homOfLE h).op := by
    dsimp only [Scheme.Hom.appLE]
    rw [Scheme.Hom.id_app]
    erw [Category.id_comp]
    try rfl
  have e2 : (𝟙 W : W ⟶ W).appLE (γ ⁻¹ᵁ U') (γ ⁻¹ᵁ U) (by rw [hUY]; exact inf_le_right) =
      W.presheaf.map (homOfLE (γ.preimage_mono h)).op := by
    dsimp only [Scheme.Hom.appLE]
    rw [Scheme.Hom.id_app]
    erw [Category.id_comp]
    try rfl
  rw [e1, e2] at key
  exact key

end Ws23C4

theorem solution
    {V W : Scheme.{u}} (γ : W ⟶ V) [IsAffineHom γ] {U U' : V.Opens}
    (hU : IsAffineOpen U) (hU' : IsAffineOpen U') (h : U ≤ U') :
    IsPushout (V.presheaf.map (homOfLE h).op) (γ.appLE U' (γ ⁻¹ᵁ U') le_rfl)
      (γ.appLE U (γ ⁻¹ᵁ U) le_rfl) (W.presheaf.map (homOfLE (γ.preimage_mono h)).op) := by
  exact Ws23C4.main γ hU hU' h

end S_AlgebraicGeometry_IsAffineHom_isPushout_map_appLE_appLE_map_of_isAffineOpen
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_IsAffineHom_isPushout_map_appLE_appLE_map_of_isAffineOpen.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.IsAffineHom.isPushout_map_appLE_appLE_map_of_isAffineOpen
    {V W : Scheme.{u}} (γ : W ⟶ V) [IsAffineHom γ] {U U' : V.Opens}
    (hU : IsAffineOpen U) (hU' : IsAffineOpen U') (h : U ≤ U') :
    IsPushout (V.presheaf.map (homOfLE h).op) (γ.appLE U' (γ ⁻¹ᵁ U') le_rfl)
      (γ.appLE U (γ ⁻¹ᵁ U) le_rfl) (W.presheaf.map (homOfLE (γ.preimage_mono h)).op) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_IsAffineHom_isPushout_map_appLE_appLE_map_of_isAffineOpen.solution

end
