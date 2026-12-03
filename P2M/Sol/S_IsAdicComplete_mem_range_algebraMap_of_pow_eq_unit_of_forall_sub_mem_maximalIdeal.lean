import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsAdicComplete_mem_range_algebraMap_of_pow_eq_unit_of_forall_sub_mem_maximalIdeal

set_option autoImplicit false

open IsLocalRing Polynomial

open IsLocalRing Polynomial

theorem solution
    {R : Type*} [CommRing R] [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (maximalIdeal R) R]
    (e : ℕ) (he : 0 < e) (heR : IsUnit (e : R)) (w : Rˣ)
    {B : Type*} [CommRing B] [IsLocalRing B] [Algebra R B] [IsLocalHom (algebraMap R B)]
    (hres : ∀ b : B, ∃ r : R, b - algebraMap R B r ∈ maximalIdeal B)
    (β : B) (hβ : β ^ e = algebraMap R B w) :
    β ∈ Set.range (algebraMap R B) := by
  classical

  obtain ⟨r₀, hr₀⟩ := hres β
  have hloc : ∀ x : R, algebraMap R B x ∈ maximalIdeal B → x ∈ maximalIdeal R := by
    intro x hx
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at hx ⊢
    exact fun hu => hx (hu.map _)
  have hwB : IsUnit (algebraMap R B (w : R)) := (Units.isUnit w).map _

  have hβu : IsUnit β := by
    have : IsUnit (β ^ e) := by rw [hβ]; exact hwB
    exact (isUnit_pow_iff he.ne').mp this
  have hr₀B : IsUnit (algebraMap R B r₀) := by
    by_contra hnu
    have h1 : algebraMap R B r₀ ∈ maximalIdeal B := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have h2 : β ∈ maximalIdeal B := by
      have := Ideal.add_mem _ hr₀ h1; rwa [sub_add_cancel] at this
    exact (IsLocalRing.mem_maximalIdeal _).mp h2 hβu
  have hr₀u : IsUnit r₀ := (isUnit_map_iff (algebraMap R B) r₀).mp hr₀B

  let f : R[X] := X ^ e - C (w : R)
  have hfm : f.Monic := monic_X_pow_sub_C (w : R) he.ne'
  have hfeval : ∀ a : R, f.eval a = a ^ e - w := fun a => by simp [f]
  have hfd : ∀ a : R, f.derivative.eval a = (e : R) * a ^ (e - 1) := fun a => by
    simp [f, derivative_X_pow]
  have h1 : f.eval r₀ ∈ maximalIdeal R := by
    apply hloc
    rw [hfeval, map_sub, map_pow, ← hβ]

    obtain ⟨c, hc⟩ := sub_dvd_pow_sub_pow (algebraMap R B r₀) β e
    rw [hc]
    refine Ideal.mul_mem_right _ _ ?_
    rw [← neg_sub]; exact (maximalIdeal B).neg_mem hr₀
  have h2 : IsUnit (Ideal.Quotient.mk (maximalIdeal R) (f.derivative.eval r₀)) := by
    refine IsUnit.map _ ?_
    rw [hfd]
    exact heR.mul (hr₀u.pow _)
  obtain ⟨r, hr, hrr₀⟩ := (IsAdicComplete.henselianRing R (maximalIdeal R)).is_henselian f hfm r₀ h1 h2
  have hre : r ^ e = w := by
    have := hr
    rw [Polynomial.IsRoot, hfeval, sub_eq_zero] at this
    exact this

  have hrB : IsUnit (algebraMap R B r) := by
    have : IsUnit (r ^ e) := by rw [hre]; exact Units.isUnit w
    exact ((isUnit_pow_iff he.ne').mp this).map _
  obtain ⟨ri, hri⟩ := hrB.exists_right_inv
  let ζ : B := β * ri
  have hζe : ζ ^ e = 1 := by
    show (β * ri) ^ e = 1
    rw [mul_pow, hβ, ← hre, map_pow, ← mul_pow, hri, one_pow]
  have hζ1 : ζ - 1 ∈ maximalIdeal B := by
    have e1 : ζ - 1 = (β - algebraMap R B r) * ri := by
      show β * ri - 1 = _
      rw [sub_mul, hri]
    rw [e1]
    refine Ideal.mul_mem_right _ _ ?_
    have : β - algebraMap R B r = (β - algebraMap R B r₀) - algebraMap R B (r - r₀) := by rw [map_sub]; ring
    rw [this]
    refine Ideal.sub_mem _ hr₀ ?_

    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    exact (IsLocalRing.mem_maximalIdeal _).mp hrr₀ ((isUnit_map_iff (algebraMap R B) _).mp hu)

  have hgeom : IsUnit (∑ i ∈ Finset.range e, ζ ^ i) := by
    by_contra hnu
    have hm : (∑ i ∈ Finset.range e, ζ ^ i) ∈ maximalIdeal B := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    have hdiff : (∑ i ∈ Finset.range e, ζ ^ i) - (e : B) ∈ maximalIdeal B := by
      rw [show (e : B) = ∑ i ∈ Finset.range e, (1 : B) by simp, ← Finset.sum_sub_distrib]
      refine Ideal.sum_mem _ fun i _ => ?_
      obtain ⟨c, hc⟩ := sub_dvd_pow_sub_pow ζ 1 i
      rw [one_pow] at hc
      rw [hc]; exact Ideal.mul_mem_right _ _ hζ1
    have heB : IsUnit ((e : ℕ) : B) := by
      have := heR.map (algebraMap R B); rwa [map_natCast] at this
    have : ((e : ℕ) : B) ∈ maximalIdeal B := by
      have := Ideal.sub_mem _ hm hdiff; rwa [sub_sub_cancel] at this
    exact (IsLocalRing.mem_maximalIdeal _).mp this heB
  have hζ : ζ = 1 := by
    have : (ζ - 1) * ∑ i ∈ Finset.range e, ζ ^ i = 0 := by rw [mul_geom_sum, hζe, sub_self]
    rw [← sub_eq_zero]
    exact (hgeom.mul_left_eq_zero).mp this
  refine ⟨r, ?_⟩

  calc algebraMap R B r = ζ * algebraMap R B r := by rw [hζ, one_mul]
    _ = β := by show β * ri * algebraMap R B r = β; rw [mul_assoc, mul_comm ri, hri, mul_one]

end S_IsAdicComplete_mem_range_algebraMap_of_pow_eq_unit_of_forall_sub_mem_maximalIdeal
end P2MW

-- merged from Theorems/Thm_IsAdicComplete_mem_range_algebraMap_of_pow_eq_unit_of_forall_sub_mem_maximalIdeal.lean
section
set_option autoImplicit false

open IsLocalRing Polynomial

theorem IsAdicComplete.mem_range_algebraMap_of_pow_eq_unit_of_forall_sub_mem_maximalIdeal
    {R : Type*} [CommRing R] [IsLocalRing R] [IsNoetherianRing R] [IsAdicComplete (maximalIdeal R) R]
    (e : ℕ) (he : 0 < e) (heR : IsUnit (e : R)) (w : Rˣ)
    {B : Type*} [CommRing B] [IsLocalRing B] [Algebra R B] [IsLocalHom (algebraMap R B)]
    (hres : ∀ b : B, ∃ r : R, b - algebraMap R B r ∈ maximalIdeal B)
    (β : B) (hβ : β ^ e = algebraMap R B w) :
    β ∈ Set.range (algebraMap R B) := by p2m_exact_reverting @_root_.P2MW.S_IsAdicComplete_mem_range_algebraMap_of_pow_eq_unit_of_forall_sub_mem_maximalIdeal.solution

end
