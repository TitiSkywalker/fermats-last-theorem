import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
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
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import P2M.Util
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isLocalization_chartAlg

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "TwoChartIntegralModel.chartAlg TwoChartIntegralModel TwoChartIntegralModel.chartBaseChange"
namespace TwoChartIntegralModel
p2m_export "AlgebraicCurve.TwoChartIntegralModel" "chartAlg mem_chartAlg_iff chartBaseChange coe_chartBaseChange chartBaseChange_algebraMap"
p2m_open "AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve"

section H5ring

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F]
variable (R' : Type u) [CommRing R'] [Algebra R R'] [Algebra R' F] [IsScalarTower R R' F]
variable (M : Submonoid R) [IsLocalization M R']

theorem exists_algebraMap_mul_mem_adjoin_of_isLocalization (S : Set F) {x : F}
    (hx : x ∈ Algebra.adjoin R' S) :
    ∃ m : M, algebraMap R F m * x ∈ Algebra.adjoin R S := by
  induction hx using Algebra.adjoin_induction with
  | mem y hy => exact ⟨1, by rw [OneMemClass.coe_one, map_one, one_mul]; exact Algebra.subset_adjoin hy⟩
  | algebraMap a =>
    obtain ⟨⟨r, m⟩, h⟩ := IsLocalization.surj M a
    refine ⟨m, ?_⟩
    have : algebraMap R F m * algebraMap R' F a = algebraMap R F r := by
      rw [IsScalarTower.algebraMap_apply R R' F (m : R), IsScalarTower.algebraMap_apply R R' F r,
        ← map_mul, mul_comm, h]
    rw [this]
    exact Subalgebra.algebraMap_mem _ r
  | add y z _ _ hy hz =>
    obtain ⟨m, hm⟩ := hy
    obtain ⟨n, hn⟩ := hz
    refine ⟨m * n, ?_⟩
    have : algebraMap R F ↑(m * n) * (y + z) =
        algebraMap R F n * (algebraMap R F m * y) + algebraMap R F m * (algebraMap R F n * z) := by
      rw [Submonoid.coe_mul, map_mul]; ring
    rw [this]
    exact add_mem (mul_mem (Subalgebra.algebraMap_mem _ _) hm)
      (mul_mem (Subalgebra.algebraMap_mem _ _) hn)
  | mul y z _ _ hy hz =>
    obtain ⟨m, hm⟩ := hy
    obtain ⟨n, hn⟩ := hz
    refine ⟨m * n, ?_⟩
    have : algebraMap R F ↑(m * n) * (y * z) =
        (algebraMap R F m * y) * (algebraMap R F n * z) := by
      rw [Submonoid.coe_mul, map_mul]; ring
    rw [this]
    exact mul_mem hm hn

theorem exists_algebraMap_mul_mem_chartAlg_of_isLocalization (S : Set F) {x : F}
    (hx : x ∈ chartAlg R' F S) :
    ∃ m : M, algebraMap R F m * x ∈ chartAlg R F S := by
  classical
  obtain ⟨p, hmonic, hroot⟩ := (mem_chartAlg_iff R' F).mp hx
  have hcoeff : ∀ i, ∃ m : M, algebraMap R F m * (p.coeff i : F) ∈ Algebra.adjoin R S :=
    fun i => exists_algebraMap_mul_mem_adjoin_of_isLocalization R F R' M S (p.coeff i).2
  choose m hm using hcoeff
  set mm : M := ∏ i ∈ Finset.range (p.natDegree + 1), m i with hmm
  have hdiv : ∀ i ≤ p.natDegree, algebraMap R F mm * (p.coeff i : F) ∈ Algebra.adjoin R S := by
    intro i hi
    have hmem : i ∈ Finset.range (p.natDegree + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hi)
    rw [hmm, ← Finset.mul_prod_erase _ _ hmem, Submonoid.coe_mul, map_mul, Submonoid.coe_finsetProd,
      map_prod, mul_comm (algebraMap R F (m i)), mul_assoc]
    exact mul_mem (prod_mem fun c _ => Subalgebra.algebraMap_mem _ _) (hm i)
  have hmmA : algebraMap R F mm ∈ Algebra.adjoin R S := Subalgebra.algebraMap_mem _ _
  set q : Polynomial F := (p.map (algebraMap (Algebra.adjoin R' S) F)).scaleRoots (algebraMap R F mm)
    with hq
  have hqmonic : q.Monic := (Polynomial.monic_scaleRoots_iff _).mpr (hmonic.map _)
  have hqroot : q.eval (algebraMap R F mm * x) = 0 := by
    rw [hq, Polynomial.scaleRoots_eval_mul, Polynomial.eval_map, hroot, mul_zero]
  have hqcoeff : ∀ i, q.coeff i ∈ Algebra.adjoin R S := by
    intro i
    rw [hq, Polynomial.coeff_scaleRoots, Polynomial.coeff_map, hmonic.natDegree_map]
    by_cases hi : i < p.natDegree
    · obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (Nat.one_le_iff_ne_zero.mpr (by omega) :
        1 ≤ p.natDegree - i)
      rw [hk, pow_add, pow_one, Subalgebra.algebraMap_def, Algebra.algebraMap_self_apply,
        show (p.coeff i : F) * (algebraMap R F mm * algebraMap R F mm ^ k) =
          algebraMap R F mm ^ k * (algebraMap R F mm * (p.coeff i : F)) by ring]
      exact mul_mem (pow_mem hmmA k) (hdiv i hi.le)
    · rcases (not_lt.mp hi).lt_or_eq with hlt | heq
      · rw [Polynomial.coeff_eq_zero_of_natDegree_lt hlt, map_zero, zero_mul]
        exact zero_mem _
      · rw [← heq, hmonic.coeff_natDegree, map_one, one_mul, Nat.sub_self, pow_zero]
        exact one_mem _
  have hlifts : q ∈ Polynomial.lifts (algebraMap (Algebra.adjoin R S) F) :=
    (Polynomial.lifts_iff_coeff_lifts q).mpr fun i => ⟨⟨q.coeff i, hqcoeff i⟩, rfl⟩
  obtain ⟨q', hq'q, -, hq'monic⟩ := Polynomial.lifts_and_natDegree_eq_and_monic hlifts hqmonic
  refine ⟨mm, (mem_chartAlg_iff R F).mpr ⟨q', hq'monic, ?_⟩⟩
  rw [Polynomial.eval₂_eq_eval_map, hq'q, hqroot]

omit [IsLocalization M R'] in
theorem chartBaseChange_injective (S : Set F) : Function.Injective (chartBaseChange R F R' S) :=
  fun x y h => Subtype.ext (by simpa only [coe_chartBaseChange] using congrArg Subtype.val h)

end H5ring

end AlgebraicCurve.TwoChartIntegralModel

open _root_.AlgebraicCurve.TwoChartIntegralModel _root_.P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isLocalization_chartAlg.AlgebraicCurve.TwoChartIntegralModel in

theorem solution
    (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F]
    (R' : Type u) [CommRing R'] [Algebra R R'] [Algebra R' F] [IsScalarTower R R' F]
    (M : Submonoid R) [IsLocalization M R'] (S : Set F) :
    letI : Algebra (AlgebraicCurve.TwoChartIntegralModel.chartAlg R F S)
        (AlgebraicCurve.TwoChartIntegralModel.chartAlg R' F S) :=
      (AlgebraicCurve.TwoChartIntegralModel.chartBaseChange R F R' S).toAlgebra
    IsLocalization (M.map (algebraMap R (AlgebraicCurve.TwoChartIntegralModel.chartAlg R F S)))
      (AlgebraicCurve.TwoChartIntegralModel.chartAlg R' F S) := by
  letI : Algebra (chartAlg R F S) (chartAlg R' F S) := (chartBaseChange R F R' S).toAlgebra
  refine (isLocalization_iff _ _).mpr ⟨?_, ?_, ?_⟩
  · rintro ⟨_, m, hm, rfl⟩
    rw [RingHom.algebraMap_toAlgebra, chartBaseChange_algebraMap]
    exact (IsLocalization.map_units R' (⟨m, hm⟩ : M)).map _
  · intro z
    obtain ⟨m, hm⟩ := exists_algebraMap_mul_mem_chartAlg_of_isLocalization R F R' M S z.2
    refine ⟨(⟨_, hm⟩, ⟨algebraMap R (chartAlg R F S) m, Submonoid.mem_map_of_mem _ m.2⟩),
      Subtype.ext ?_⟩
    simp only [RingHom.algebraMap_toAlgebra, Subalgebra.coe_mul, coe_chartBaseChange,
      Subalgebra.coe_algebraMap]
    exact mul_comm _ _
  · intro x y h
    rw [RingHom.algebraMap_toAlgebra] at h
    exact ⟨1, by rw [chartBaseChange_injective R F R' S h]⟩
