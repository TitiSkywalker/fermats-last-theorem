import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.Valuation.LocalSubring
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_eq_of_stalk_le_valuationSubring_of_maximalIdeal_le_of_isSeparated

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace CenterUniqueBody

variable {X : Scheme.{0}} [IsIntegral X] (𝒪v : ValuationSubring X.functionField)

noncomputable def locMap (x : X) (h : ∀ g : X.presheaf.stalk x, algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v) :
    X.presheaf.stalk x →+* 𝒪v :=
  (algebraMap (X.presheaf.stalk x) X.functionField).codRestrict 𝒪v h

theorem algebraMap_comp_locMap (x : X) (h : ∀ g : X.presheaf.stalk x, algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v) :
    (algebraMap 𝒪v X.functionField).comp (locMap 𝒪v x h) = algebraMap (X.presheaf.stalk x) X.functionField :=
  RingHom.ext fun _ => rfl

theorem isLocalHom_locMap (x : X) (h : ∀ g : X.presheaf.stalk x, algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v)
    (h' : ∀ g : X.presheaf.stalk x, g ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x) →
      algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v.nonunits) :
    IsLocalHom (locMap 𝒪v x h) := by
  refine ((IsLocalRing.local_hom_TFAE (locMap 𝒪v x h)).out 3 0).mp ?_
  intro g hg
  rw [Ideal.mem_comap, ValuationSubring.valuation_lt_one_iff]
  exact h' g hg

noncomputable def lift (x : X) (h : ∀ g : X.presheaf.stalk x, algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v) :
    Spec (CommRingCat.of 𝒪v) ⟶ X :=
  Spec.map (CommRingCat.ofHom (locMap 𝒪v x h)) ≫ X.fromSpecStalk x

theorem algebraMap_stalk_eq (x : X) :
    algebraMap (X.presheaf.stalk x) X.functionField =
      (X.presheaf.stalkSpecializes ((genericPoint_spec X).specializes (Set.mem_univ x))).hom := rfl

theorem generic_comp_lift (x : X) (h : ∀ g : X.presheaf.stalk x, algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v) :
    Spec.map (CommRingCat.ofHom (algebraMap 𝒪v X.functionField)) ≫ lift 𝒪v x h =
      X.fromSpecStalk (genericPoint X) := by
  rw [lift, ← Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp, algebraMap_comp_locMap, algebraMap_stalk_eq,
    CommRingCat.ofHom_hom]
  exact Scheme.SpecMap_stalkSpecializes_fromSpecStalk _

theorem lift_closedPoint (x : X) (h : ∀ g : X.presheaf.stalk x, algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v)
    (h' : ∀ g : X.presheaf.stalk x, g ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x) →
      algebraMap (X.presheaf.stalk x) X.functionField g ∈ 𝒪v.nonunits) :
    lift 𝒪v x h (IsLocalRing.closedPoint 𝒪v) = x := by
  haveI : IsLocalHom (CommRingCat.ofHom (locMap 𝒪v x h)).hom := isLocalHom_locMap 𝒪v x h h'
  rw [lift, Scheme.Hom.comp_apply, AlgebraicGeometry.Spec_closedPoint, Scheme.fromSpecStalk_closedPoint]

end CenterUniqueBody

open CenterUniqueBody in
theorem solution
    {X : Scheme.{0}} [IsIntegral X] [X.IsSeparated]
    (𝒪v : ValuationSubring X.functionField) (x₁ x₂ : X)
    (h₁ : ∀ g : X.presheaf.stalk x₁, algebraMap (X.presheaf.stalk x₁) X.functionField g ∈ 𝒪v)
    (h₁' : ∀ g : X.presheaf.stalk x₁, g ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x₁) →
      algebraMap (X.presheaf.stalk x₁) X.functionField g ∈ 𝒪v.nonunits)
    (h₂ : ∀ g : X.presheaf.stalk x₂, algebraMap (X.presheaf.stalk x₂) X.functionField g ∈ 𝒪v)
    (h₂' : ∀ g : X.presheaf.stalk x₂, g ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x₂) →
      algebraMap (X.presheaf.stalk x₂) X.functionField g ∈ 𝒪v.nonunits) :
    x₁ = x₂ := by

  let S : ValuativeCommSq (terminal.from X) :=
    { R := 𝒪v
      K := X.functionField
      i₁ := X.fromSpecStalk (genericPoint X)
      i₂ := terminal.from _
      commSq := ⟨terminal.hom_ext _ _⟩ }
  have hsub : Subsingleton S.commSq.LiftStruct := IsSeparated.valuativeCriterion (terminal.from X) S
  let l₁ : S.commSq.LiftStruct := ⟨lift 𝒪v x₁ h₁, generic_comp_lift 𝒪v x₁ h₁, terminal.hom_ext _ _⟩
  let l₂ : S.commSq.LiftStruct := ⟨lift 𝒪v x₂ h₂, generic_comp_lift 𝒪v x₂ h₂, terminal.hom_ext _ _⟩
  have hl : lift 𝒪v x₁ h₁ = lift 𝒪v x₂ h₂ := congrArg CommSq.LiftStruct.l (hsub.elim l₁ l₂)
  rw [← lift_closedPoint 𝒪v x₁ h₁ h₁', ← lift_closedPoint 𝒪v x₂ h₂ h₂', hl]

end S_AlgebraicGeometry_eq_of_stalk_le_valuationSubring_of_maximalIdeal_le_of_isSeparated
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_eq_of_stalk_le_valuationSubring_of_maximalIdeal_le_of_isSeparated.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry
theorem AlgebraicGeometry.eq_of_stalk_le_valuationSubring_of_maximalIdeal_le_of_isSeparated
    {X : Scheme.{0}} [IsIntegral X] [X.IsSeparated]
    (𝒪v : ValuationSubring X.functionField) (x₁ x₂ : X)
    (h₁ : ∀ g : X.presheaf.stalk x₁, algebraMap (X.presheaf.stalk x₁) X.functionField g ∈ 𝒪v)
    (h₁' : ∀ g : X.presheaf.stalk x₁, g ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x₁) →
      algebraMap (X.presheaf.stalk x₁) X.functionField g ∈ 𝒪v.nonunits)
    (h₂ : ∀ g : X.presheaf.stalk x₂, algebraMap (X.presheaf.stalk x₂) X.functionField g ∈ 𝒪v)
    (h₂' : ∀ g : X.presheaf.stalk x₂, g ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x₂) →
      algebraMap (X.presheaf.stalk x₂) X.functionField g ∈ 𝒪v.nonunits) :
    x₁ = x₂ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_eq_of_stalk_le_valuationSubring_of_maximalIdeal_le_of_isSeparated.solution

end
