import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.PullbackCarrier
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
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
import Mathlib.Algebra.Category.Ring.LinearAlgebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.ResidueField
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Shift.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_ModulesBaseChangeHom
import P2M.Sol.S_AlgebraicGeometry_Scheme_Modules_bijective_unit_app_of_le_opensRange
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_isIso_baseChangeHom_of_isOpenImmersion

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {X T Y S : Scheme.{u}} {π : X ⟶ T} {j : S ⟶ T} [IsOpenImmersion j] {ρ : Y ⟶ S} {u : Y ⟶ X}
    (hu : IsPullback u ρ π j) (F : X.Modules) :
    IsIso (Scheme.Modules.baseChangeHom hu.w F) := by

  haveI : IsOpenImmersion u := by
    rw [show u = hu.isoPullback.hom ≫ pullback.fst π j from hu.isoPullback_hom_fst.symm]
    infer_instance
  have hrange : ∀ U : T.Opens, U ≤ j.opensRange → π ⁻¹ᵁ U ≤ u.opensRange := by
    intro U hU x hx
    obtain ⟨s, hs⟩ := hU hx
    obtain ⟨z, hz, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := π) (g := j) x s hs.symm
    refine ⟨hu.isoPullback.inv.base z, ?_⟩
    change (hu.isoPullback.inv ≫ u).base z = x
    rw [hu.isoPullback_inv_fst]
    exact hz
  rw [Scheme.Modules.Hom.isIso_iff_isIso_app]
  intro V

  suffices h : ∀ W : S.Opens, W = j ⁻¹ᵁ (j ''ᵁ V) → IsIso ((Scheme.Modules.baseChangeHom hu.w F).app W) from
    h V (j.preimage_image_eq V).symm
  intro W hW
  subst hW
  have hUle : j ''ᵁ V ≤ j.opensRange := j.image_le_opensRange V
  haveI i1 : IsIso (((Scheme.Modules.pullbackPushforwardAdjunction j).unit.app
      ((Scheme.Modules.pushforward π).obj F)).app (j ''ᵁ V)) :=
    (ConcreteCategory.isIso_iff_bijective _).mpr
      (Scheme.Modules.bijective_unit_app_of_le_opensRange j _ _ hUle)
  haveI i2 : IsIso (((Scheme.Modules.pullbackPushforwardAdjunction u).unit.app F).app (π ⁻¹ᵁ (j ''ᵁ V))) :=
    (ConcreteCategory.isIso_iff_bijective _).mpr
      (Scheme.Modules.bijective_unit_app_of_le_opensRange u F _ (hrange _ hUle))
  have key := Scheme.Modules.unit_app_app_comp_baseChangeHom_app π j ρ u hu.w F (j ''ᵁ V)
  have hc : IsIso ((((Scheme.Modules.pullbackPushforwardAdjunction j).unit.app
      ((Scheme.Modules.pushforward π).obj F)).app (j ''ᵁ V)) ≫
        (Scheme.Modules.baseChangeHom hu.w F).app (j ⁻¹ᵁ (j ''ᵁ V))) := by
    rw [key]
    refine @IsIso.comp_isIso _ _ _ _ _ _ _ i2 ?_
    first
      | exact Functor.map_isIso _ _
      | exact @Functor.map_isIso _ _ _ _ _ _ _ _ (isIso_op _)
  exact IsIso.of_isIso_comp_left (((Scheme.Modules.pullbackPushforwardAdjunction j).unit.app
    ((Scheme.Modules.pushforward π).obj F)).app (j ''ᵁ V)) ((Scheme.Modules.baseChangeHom hu.w F).app (j ⁻¹ᵁ (j ''ᵁ V)))
