import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_finiteDimensional_coind_and_finrank_eq_index_mul

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

p2m_open "CategoryTheory CategoryTheory.MonoidalCategory Module"
open scoped Classical TensorProduct

namespace CycBaseDimCoind

open Representation

variable {k : Type} [Field k] {G : Type} [Group G] (H : Subgroup G)
  {V : Type} [AddCommGroup V] [Module k V] (σ : Representation k H V)

noncomputable def sec (q : Quotient (QuotientGroup.rightRel H)) : G := q.out

lemma mk_sec (q : Quotient (QuotientGroup.rightRel H)) :
    Quotient.mk (QuotientGroup.rightRel H) (sec H q) = q :=
  Quotient.out_eq q

lemma sec_spec (g : G) : g * (sec H (Quotient.mk (QuotientGroup.rightRel H) g))⁻¹ ∈ H := by
  have h := Quotient.mk_out (s := QuotientGroup.rightRel H) g
  exact QuotientGroup.rightRel_apply.mp h

omit [AddCommGroup V] [Module k V] in
lemma aux {W : Type} [AddCommGroup W] [Module k W] (τ : Representation k H W)
    (f : Quotient (QuotientGroup.rightRel H) → W)
    {q q' : Quotient (QuotientGroup.rightRel H)} (hq : q = q') (x : G)
    (hx : x * (sec H q)⁻¹ ∈ H) (hx' : x * (sec H q')⁻¹ ∈ H) :
    τ ⟨x * (sec H q)⁻¹, hx⟩ (f q) = τ ⟨x * (sec H q')⁻¹, hx'⟩ (f q') := by
  subst hq; rfl

noncomputable def coindVEquivFun :
    coindV H.subtype σ ≃ₗ[k] (Quotient (QuotientGroup.rightRel H) → V) where
  toFun F q := (F : G → V) (sec H q)
  invFun f := ⟨fun g => σ ⟨g * (sec H (Quotient.mk _ g))⁻¹, sec_spec H g⟩ (f (Quotient.mk _ g)), by
    rw [mem_coindV]
    intro h g
    have hq : Quotient.mk (QuotientGroup.rightRel H) ((h : G) * g) = Quotient.mk _ g :=
      Quotient.sound (QuotientGroup.rightRel_apply.mpr (by simp))
    simp only [Subgroup.coe_subtype]
    rw [aux H σ f hq ((h : G) * g) (sec_spec H _)
      (by simpa only [mul_assoc] using H.mul_mem h.2 (sec_spec H g))]
    rw [← Module.End.mul_apply, ← map_mul]
    congr 2
    exact Subtype.ext (mul_assoc _ _ _)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv F := by
    apply Subtype.ext; funext g
    have hF := (mem_coindV _ _ _).mp F.2 ⟨g * (sec H (Quotient.mk _ g))⁻¹, sec_spec H g⟩
      (sec H (Quotient.mk _ g))
    simp only [Subgroup.coe_subtype, inv_mul_cancel_right] at hF
    exact hF.symm
  right_inv f := by
    funext q
    show σ ⟨sec H q * (sec H (Quotient.mk _ (sec H q)))⁻¹, _⟩ (f (Quotient.mk _ (sec H q))) = f q
    rw [aux H σ f (mk_sec H q) (sec H q) (sec_spec H (sec H q)) (by simp)]
    simp only [mul_inv_cancel]
    rw [show (⟨1, H.one_mem⟩ : H) = 1 from rfl, map_one, Module.End.one_apply]

end CycBaseDimCoind

theorem solution
    {k : Type} [Field k] {G : Type} [Group G] (H : Subgroup G) [H.FiniteIndex]
    (N : Rep.{0} k H) [FiniteDimensional k N] :
    FiniteDimensional k (Rep.coind H.subtype N) ∧
      Module.finrank k (Rep.coind H.subtype N) = H.index * Module.finrank k N := by
  haveI : Finite (Quotient (QuotientGroup.rightRel H)) :=
    Finite.of_equiv _ (QuotientGroup.quotientRightRelEquivQuotientLeftRel H).symm
  haveI : Fintype (Quotient (QuotientGroup.rightRel H)) := Fintype.ofFinite _
  let e : (Rep.coind H.subtype N) ≃ₗ[k] (Quotient (QuotientGroup.rightRel H) → N) :=
    CycBaseDimCoind.coindVEquivFun H N.ρ
  refine ⟨LinearEquiv.finiteDimensional e.symm, ?_⟩
  rw [LinearEquiv.finrank_eq e, Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ,
    smul_eq_mul, Subgroup.index,
    ← Nat.card_congr (QuotientGroup.quotientRightRelEquivQuotientLeftRel H),
    Nat.card_eq_fintype_card]

end S_Rep_finiteDimensional_coind_and_finrank_eq_index_mul
end P2MW

-- merged from Theorems/Thm_Rep_finiteDimensional_coind_and_finrank_eq_index_mul.lean
section
set_option autoImplicit false

open CategoryTheory MonoidalCategory Module
open scoped Classical TensorProduct

theorem Rep.finiteDimensional_coind_and_finrank_eq_index_mul
    {k : Type} [Field k] {G : Type} [Group G] (H : Subgroup G) [H.FiniteIndex]
    (N : Rep.{0} k H) [FiniteDimensional k N] :
    FiniteDimensional k (Rep.coind H.subtype N) ∧
      Module.finrank k (Rep.coind H.subtype N) = H.index * Module.finrank k N := by p2m_exact_reverting @_root_.P2MW.S_Rep_finiteDimensional_coind_and_finrank_eq_index_mul.solution

end
