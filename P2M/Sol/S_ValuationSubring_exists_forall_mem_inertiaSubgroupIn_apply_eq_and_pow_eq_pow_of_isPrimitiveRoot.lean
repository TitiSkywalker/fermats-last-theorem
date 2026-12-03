import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.FieldTheory.Galois.Profinite
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Cyclotomic.Gal
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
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
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Invariant.Profinite
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.ModCases
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_FLTPrelim_Ramification
import Theorems.Thm_ValuationSubring_exists_mem_inertiaSubgroupIn_apply_eq_pow_of_pow_prime_pow_eq_one
namespace P2MW.S_ValuationSubring_exists_forall_mem_inertiaSubgroupIn_apply_eq_and_pow_eq_pow_of_isPrimitiveRoot

set_option autoImplicit false

namespace KummerDescent

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

lemma exists_forall_apply_eq_pow {n : ℕ} (hn : 0 < n) {ζ : L} (hζ : IsPrimitiveRoot ζ n) (σ : L ≃ₐ[K] L) :
    ∃ a : ℕ, ∀ η : L, η ^ n = 1 → σ η = η ^ a := by
  haveI : NeZero n := ⟨hn.ne'⟩
  have h1 : (σ ζ) ^ n = 1 := by rw [← map_pow, hζ.pow_eq_one, map_one]
  obtain ⟨a, -, ha⟩ := hζ.eq_pow_of_pow_eq_one h1
  refine ⟨a, fun η hη => ?_⟩
  obtain ⟨b, -, rfl⟩ := hζ.eq_pow_of_pow_eq_one hη
  rw [map_pow, ← ha, ← pow_mul, ← pow_mul, mul_comm]

theorem exists_forall_apply_eq_and_pow_eq_pow {n : ℕ} (hn : 0 < n) (I : Subgroup (L ≃ₐ[K] L)) {ζ : L}
    (hζ : IsPrimitiveRoot ζ n) (g₀ : L ≃ₐ[K] L) (hg₀ : g₀ ∈ I) (hg₀act : ∀ η : L, η ^ n = 1 → g₀ η = η ^ 2)
    (w : L) (hw : ∀ σ ∈ I, σ ζ = ζ → σ w = w) (hx : ∀ σ ∈ I, σ (w ^ n) = w ^ n) :
    ∃ w' : L, (∀ σ ∈ I, σ w' = w') ∧ w' ^ n = w ^ n := by
  by_cases hw0 : w = 0
  · exact ⟨0, fun σ _ => map_zero σ, by rw [hw0]⟩

  let η : (L ≃ₐ[K] L) → L := fun σ => σ w / w
  have hηw : ∀ σ : L ≃ₐ[K] L, σ w = η σ * w := fun σ => by
    change σ w = σ w / w * w
    rw [div_mul_cancel₀ _ hw0]
  have hηn : ∀ σ ∈ I, η σ ^ n = 1 := fun σ hσ => by
    change (σ w / w) ^ n = 1
    rw [div_pow, ← map_pow, hx σ hσ, div_self (pow_ne_zero _ hw0)]
  have hη0 : ∀ σ ∈ I, η σ ≠ 0 := fun σ hσ h => by
    have h1 := hηn σ hσ
    rw [h, zero_pow hn.ne'] at h1
    exact zero_ne_one h1

  have key : ∀ σ ∈ I, σ (η g₀) = η σ * η g₀ := by
    intro σ hσ
    obtain ⟨a, ha⟩ := exists_forall_apply_eq_pow hn hζ σ
    have hζa : (ζ ^ a) ^ n = 1 := by rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]

    have hL : (σ * g₀) ζ = ζ ^ (2 * a) := by
      rw [AlgEquiv.mul_apply, hg₀act ζ hζ.pow_eq_one, map_pow, ha ζ hζ.pow_eq_one, ← pow_mul, mul_comm]
    have hR : (g₀ * σ) ζ = ζ ^ (2 * a) := by
      rw [AlgEquiv.mul_apply, ha ζ hζ.pow_eq_one, hg₀act _ hζa, ← pow_mul, mul_comm]

    have hdI : (g₀ * σ)⁻¹ * (σ * g₀) ∈ I :=
      I.mul_mem (I.inv_mem (I.mul_mem hg₀ hσ)) (I.mul_mem hσ hg₀)
    have hdζ : ((g₀ * σ)⁻¹ * (σ * g₀)) ζ = ζ := by
      rw [AlgEquiv.mul_apply, hL, ← hR, ← AlgEquiv.mul_apply, inv_mul_cancel, AlgEquiv.one_apply]
    have hdw := hw _ hdI hdζ
    have hcommw : (σ * g₀) w = (g₀ * σ) w := by
      have h2 := congrArg (g₀ * σ) hdw
      rwa [← AlgEquiv.mul_apply, ← mul_assoc, mul_inv_cancel, one_mul] at h2
    have hL' : (σ * g₀) w = σ (η g₀) * η σ * w := by
      rw [AlgEquiv.mul_apply, hηw g₀, map_mul, hηw σ, mul_assoc]
    have hR' : (g₀ * σ) w = η σ ^ 2 * η g₀ * w := by
      rw [AlgEquiv.mul_apply, hηw σ, map_mul, hg₀act _ (hηn σ hσ), hηw g₀, mul_assoc]
    rw [hL', hR'] at hcommw
    have h3 : σ (η g₀) * η σ = η σ ^ 2 * η g₀ := mul_right_cancel₀ hw0 hcommw
    apply mul_right_cancel₀ (hη0 σ hσ)
    rw [h3]
    ring
  refine ⟨w / η g₀, fun σ hσ => ?_, ?_⟩
  · rw [map_div₀, key σ hσ, hηw σ, mul_comm (η σ) w, mul_comm (η σ) (η g₀), mul_div_mul_right _ _ (hη0 σ hσ)]
  · rw [div_pow, hηn g₀ hg₀, div_one]

end KummerDescent

theorem solution
    (p : ℕ) (hp : p.Prime) (hp2 : p ≠ 2) (N : ℕ) (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime p)
    (ζ : AlgebraicClosure ℚ) (hζ : IsPrimitiveRoot ζ (p ^ N)) (w : AlgebraicClosure ℚ)
    (hw : ∀ σ ∈ P.inertiaSubgroupIn ℚ, σ ζ = ζ → σ w = w)
    (hx : ∀ σ ∈ P.inertiaSubgroupIn ℚ, σ (w ^ p ^ N) = w ^ p ^ N) :
    ∃ w' : AlgebraicClosure ℚ, (∀ σ ∈ P.inertiaSubgroupIn ℚ, σ w' = w') ∧ w' ^ p ^ N = w ^ p ^ N := by
  have hn : 0 < p ^ N := pow_pos hp.pos N
  have h2 : Nat.Coprime 2 (p ^ N) :=
    ((Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2)).pow_right N
  obtain ⟨g₀, hg₀, hg₀act⟩ :=
    ValuationSubring.exists_mem_inertiaSubgroupIn_apply_eq_pow_of_pow_prime_pow_eq_one P hp hP N
      (ZMod.unitOfCoprime 2 h2)
  refine KummerDescent.exists_forall_apply_eq_and_pow_eq_pow hn (P.inertiaSubgroupIn ℚ) hζ g₀ hg₀ ?_ w hw hx
  intro η hη
  have hmod : η ^ (2 % p ^ N) = η ^ 2 := by
    conv_rhs => rw [← Nat.div_add_mod 2 (p ^ N), pow_add, pow_mul, hη, one_pow, one_mul]
  have hthis := hg₀act η hη
  rw [ZMod.coe_unitOfCoprime, ZMod.val_natCast, hmod] at hthis
  convert hthis using 1
