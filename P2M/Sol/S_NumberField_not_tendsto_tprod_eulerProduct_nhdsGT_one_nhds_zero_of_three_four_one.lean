import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Homology.ComplexShape
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PNat.Order
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.DedekindZeta
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Lean.Meta.Inductive
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Ideal.Asymptotics
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one

set_option autoImplicit false

noncomputable section

open NumberField Filter Complex IsDedekindDomain
open scoped Topology Classical

namespace Ws41
namespace EulerZeta

universe u

variable (K : Type u) [Field K] [NumberField K]

def idealCount (n : ℕ) : ℕ := Nat.card {I : Ideal (𝓞 K) // Ideal.absNorm I = n}

scoped instance finite_fiber (n : ℕ) : Finite {I : Ideal (𝓞 K) // Ideal.absNorm I = n} :=
  (Ideal.finite_setOf_absNorm_eq n).to_subtype

theorem idealCount_zero : idealCount K 0 = 1 := by
  rw [idealCount]
  have : Unique {I : Ideal (𝓞 K) // Ideal.absNorm I = 0} :=
    { default := ⟨⊥, Ideal.absNorm_eq_zero_iff.mpr rfl⟩
      uniq := fun I => Subtype.ext (Ideal.absNorm_eq_zero_iff.mp I.2) }
  exact Nat.card_unique

theorem tendsto_sum_idealCount_div :
    Tendsto (fun n : ℕ => (∑ k ∈ Finset.Icc 1 n, (idealCount K k : ℝ)) / n) atTop
      (𝓝 (dedekindZeta_residue K)) := by
  rw [dedekindZeta_residue]
  refine ((NumberField.Ideal.tendsto_norm_le_div_atTop₀ K).comp tendsto_natCast_atTop_atTop).congr
    fun n => ?_
  simp only [Function.comp_apply, Nat.cast_le, ← Nat.cast_sum]
  congr
  rw [← add_left_inj 1, ← Ideal.card_norm_le_eq_card_norm_le_add_one,
    show Finset.Icc 1 n = Finset.Ioc 0 n from Finset.Icc_succ_left_eq_Ioc _ _,
    show 1 = idealCount K 0 from (idealCount_zero K).symm,
    Finset.sum_Ioc_add_eq_sum_Icc (n.zero_le)]
  simp only [idealCount]
  rw [← Finset.card_preimage_eq_sum_card_image_eq (fun k _ => Ideal.finite_setOf_absNorm_eq k)]
  simp [Set.coe_eq_subtype]

theorem isBigO_sum_idealCount :
    (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, (idealCount K k : ℝ)) =O[atTop] fun n => (n : ℝ) ^ (1 : ℝ) := by
  have h1 : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, (idealCount K k : ℝ)) =O[atTop] fun n => (n : ℝ) := by
    refine Asymptotics.isBigO_of_div_tendsto_nhds ?_ _ (tendsto_sum_idealCount_div K)
    filter_upwards [eventually_ne_atTop 0] with n hn h0
    exact absurd h0 (Nat.cast_ne_zero.mpr hn)
  exact h1.congr_right fun n => (Real.rpow_one _).symm

theorem LSeriesSummable_idealCount {z : ℂ} (hz : 1 < z.re) :
    LSeriesSummable (fun n => (idealCount K n : ℂ)) z := by
  have h := LSeriesSummable_of_sum_norm_bigO_and_nonneg (f := fun n => (idealCount K n : ℝ))
    (isBigO_sum_idealCount K) (fun n => Nat.cast_nonneg _) zero_le_one hz
  simpa only [Complex.ofReal_natCast] using h

theorem tsum_fiber_const {M : Type} [AddCommMonoid M] [TopologicalSpace M] [T2Space M] (n : ℕ) (c : M) :
    ∑' _I : {I : Ideal (𝓞 K) // Ideal.absNorm I = n}, c = idealCount K n • c := by
  haveI : Fintype {I : Ideal (𝓞 K) // Ideal.absNorm I = n} := Fintype.ofFinite _
  rw [tsum_fintype, Finset.sum_const, Finset.card_univ, idealCount, Nat.card_eq_fintype_card]

theorem summable_absNorm_rpow {σ : ℝ} (hσ : 1 < σ) :
    Summable fun I : Ideal (𝓞 K) => (Ideal.absNorm I : ℝ) ^ (-σ) := by
  set e := Equiv.sigmaFiberEquiv (Ideal.absNorm : Ideal (𝓞 K) → ℕ) with he
  rw [← e.summable_iff]
  have hnn : ∀ p, 0 ≤ ((fun I : Ideal (𝓞 K) => (Ideal.absNorm I : ℝ) ^ (-σ)) ∘ e) p := fun p =>
    Real.rpow_nonneg (Nat.cast_nonneg _) _
  have hfib : ∀ (n : ℕ) (c : {I : Ideal (𝓞 K) // Ideal.absNorm I = n}),
      ((fun I : Ideal (𝓞 K) => (Ideal.absNorm I : ℝ) ^ (-σ)) ∘ e) ⟨n, c⟩ = (n : ℝ) ^ (-σ) := fun n c => by
    simp only [Function.comp_apply, he, Equiv.sigmaFiberEquiv, Equiv.coe_fn_mk, c.2]
  refine (summable_sigma_of_nonneg hnn).mpr ⟨fun n => ?_, ?_⟩
  · exact Summable.of_finite
  · simp_rw [hfib, tsum_fiber_const, nsmul_eq_mul]
    have hL : Summable fun n => ‖LSeries.term (fun n => (idealCount K n : ℂ)) σ n‖ :=
      summable_norm_iff.mpr (LSeriesSummable_idealCount K (z := σ) (by simpa using hσ))
    refine hL.congr fun n => ?_
    rw [LSeries.norm_term_eq]
    split_ifs with h0
    · rw [h0, Nat.cast_zero, Real.zero_rpow (neg_ne_zero.mpr (by linarith : σ ≠ 0)), mul_zero]
    · rw [Complex.norm_natCast, Complex.ofReal_re, Real.rpow_neg (Nat.cast_nonneg n), div_eq_mul_inv]

theorem summable_norm_absNorm_cpow {z : ℂ} (hz : 1 < z.re) :
    Summable fun I : Ideal (𝓞 K) => ‖((Ideal.absNorm I : ℕ) : ℂ) ^ (-z)‖ := by
  have hz0 : -z ≠ 0 := neg_ne_zero.mpr fun h => by rw [h, Complex.zero_re] at hz; linarith
  refine (summable_absNorm_rpow K hz).congr fun I => ?_
  rcases Nat.eq_zero_or_pos (Ideal.absNorm I) with h | h
  · rw [h, Nat.cast_zero, Nat.cast_zero, Complex.zero_cpow hz0, norm_zero,
      Real.zero_rpow (neg_ne_zero.mpr (by linarith : z.re ≠ 0))]
  · rw [Complex.norm_natCast_cpow_of_pos h, Complex.neg_re]

theorem summable_absNorm_cpow {z : ℂ} (hz : 1 < z.re) :
    Summable fun I : Ideal (𝓞 K) => ((Ideal.absNorm I : ℕ) : ℂ) ^ (-z) :=
  (summable_norm_absNorm_cpow K hz).of_norm

abbrev Primes : Type u := {Q : Ideal (𝓞 K) // Prime Q}

theorem two_le_absNorm (Q : Primes K) : 2 ≤ Ideal.absNorm Q.1 := by
  have h0 : Ideal.absNorm Q.1 ≠ 0 := fun h =>
    Q.2.ne_zero (by rw [Ideal.zero_eq_bot]; exact Ideal.absNorm_eq_zero_iff.mp h)
  have h1 : Ideal.absNorm Q.1 ≠ 1 := fun h =>
    Q.2.not_unit (Ideal.isUnit_iff.mpr (Ideal.absNorm_eq_one_iff.mp h))
  omega

def primesEquiv : HeightOneSpectrum (𝓞 K) ≃ Primes K where
  toFun v := ⟨v.asIdeal, v.prime⟩
  invFun Q := ⟨Q.1, Ideal.isPrime_of_prime Q.2, fun h => Q.2.ne_zero (by rw [Ideal.zero_eq_bot]; exact h)⟩
  left_inv v := rfl
  right_inv Q := rfl

theorem summable_spectrum {s : ℂ} (hs : 1 < s.re) :
    Summable fun v : HeightOneSpectrum (𝓞 K) => ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ^ (-s) :=
  (summable_absNorm_cpow K hs).comp_injective fun _ _ h => HeightOneSpectrum.ext h

theorem two_le_absNorm_spectrum (v : HeightOneSpectrum (𝓞 K)) : 2 ≤ Ideal.absNorm v.asIdeal :=
  two_le_absNorm K (primesEquiv K v)

theorem norm_cpow_le_half {s : ℂ} (hs : 1 ≤ s.re) (v : HeightOneSpectrum (𝓞 K)) :
    ‖((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ^ (-s)‖ ≤ 1 / 2 := by
  have h2 := two_le_absNorm_spectrum K v
  rw [Complex.norm_natCast_cpow_of_pos (by omega) (-s), Complex.neg_re]
  have h2' : (2 : ℝ) ≤ (Ideal.absNorm v.asIdeal : ℕ) := by exact_mod_cast h2
  calc ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-s.re)
      ≤ (2 : ℝ) ^ (-s.re) := Real.rpow_le_rpow_of_nonpos (by norm_num) h2' (by linarith)
    _ ≤ (2 : ℝ) ^ (-1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)
    _ = 1 / 2 := by rw [Real.rpow_neg_one]; norm_num

section L0

variable {K}

variable {S : Finset (HeightOneSpectrum (𝓞 K))} {z : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} → ℂ}

theorem norm_term_le (hz : ∀ v, ‖z v‖ ≤ 1) (s : ℂ) (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ‖z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ ≤ ‖((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ := by
  rw [norm_mul]
  exact mul_le_of_le_one_left (norm_nonneg _) (hz v)

theorem norm_term_le_half (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ‖z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ ≤ 1 / 2 :=
  (norm_term_le hz s v).trans (norm_cpow_le_half K hs v.1)

theorem half_le_re_one_sub_term (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    (1 : ℝ) / 2 ≤ ((1 : ℂ) - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)).re := by
  have h := norm_term_le_half hz hs v
  have hre := abs_re_le_norm (z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))
  rw [Complex.sub_re, Complex.one_re]
  have := le_abs_self ((z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)).re)
  linarith

theorem one_sub_term_ne_zero (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    (1 : ℂ) - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s) ≠ 0 := by
  intro h
  have := half_le_re_one_sub_term hz hs v
  rw [h, Complex.zero_re] at this
  norm_num at this

theorem arg_one_sub_term_ne_pi (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ((1 : ℂ) - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)).arg ≠ Real.pi := by
  rw [Ne, Complex.arg_eq_pi_iff, not_and_or]
  left
  have := half_le_re_one_sub_term hz hs v
  linarith

theorem norm_log_inv_one_sub_le (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 ≤ s.re)
    (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}) :
    ‖log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)‖
      ≤ (3 / 2) * ‖((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖ := by
  rw [Complex.log_inv _ (arg_one_sub_term_ne_pi hz hs v), norm_neg, sub_eq_add_neg]
  refine (Complex.norm_log_one_add_half_le_self ?_).trans ?_
  · rw [norm_neg]; exact norm_term_le_half hz hs v
  · rw [norm_neg]; exact mul_le_mul_of_nonneg_left (norm_term_le hz s v) (by norm_num)

theorem summable_log_inv_one_sub (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 < s.re) :
    Summable fun v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} =>
      log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹) := by
  have hxs : Summable fun v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S} =>
      ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s) := (summable_spectrum K hs).subtype _
  exact Summable.of_norm_bounded (g := fun v => (3 / 2) * ‖((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s)‖)
    (hxs.norm.mul_left _) fun v => norm_log_inv_one_sub_le hz hs.le v

theorem tprod_eq_cexp (hz : ∀ v, ‖z v‖ ≤ 1) {s : ℂ} (hs : 1 < s.re) :
    ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S}, (1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹
      = cexp (∑' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ S},
          log ((1 - z v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)) :=
  (Complex.cexp_tsum_eq_tprod (fun v => inv_ne_zero (one_sub_term_ne_zero hz hs.le v))
    (summable_log_inv_one_sub hz hs)).symm

end L0

section N2

variable {K}
variable {T : Finset (HeightOneSpectrum (𝓞 K))}

theorem cpow_neg_ofReal_eq (v : HeightOneSpectrum (𝓞 K)) (σ : ℝ) :
    ((Ideal.absNorm v.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)) = ((((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-σ) : ℝ) : ℂ) := by
  rw [Complex.ofReal_cpow (Nat.cast_nonneg _), Complex.ofReal_natCast, Complex.ofReal_neg]

theorem rpow_neg_lt_one (v : HeightOneSpectrum (𝓞 K)) {σ : ℝ} (hσ : 1 < σ) :
    ((Ideal.absNorm v.asIdeal : ℕ) : ℝ) ^ (-σ) < 1 := by
  have h2 : (1 : ℝ) < (Ideal.absNorm v.asIdeal : ℕ) := by
    exact_mod_cast lt_of_lt_of_le one_lt_two (two_le_absNorm_spectrum K v)
  exact Real.rpow_lt_one_of_one_lt_of_neg h2 (by linarith)

theorem re_log_comb_nonneg' {a : ℝ} (ha₀ : 0 ≤ a) (ha₁ : a < 1) {z : ℂ} (hz : ‖z‖ = 1) :
    0 ≤ 3 * (-log (1 - a)).re + 4 * (-log (1 - a * z)).re + (-log (1 - a * z ^ 2)).re := by
  have hac₀ : ‖(a : ℂ)‖ < 1 := by
    simp only [Complex.norm_of_nonneg ha₀, ha₁]
  have hac₁ : ‖a * z‖ < 1 := by rwa [norm_mul, hz, mul_one]
  have hac₂ : ‖a * z ^ 2‖ < 1 := by rwa [norm_mul, norm_pow, hz, one_pow, mul_one]
  rw [← ((hasSum_re <| hasSum_taylorSeries_neg_log hac₀).mul_left 3).add
    ((hasSum_re <| hasSum_taylorSeries_neg_log hac₁).mul_left 4) |>.add
    (hasSum_re <| hasSum_taylorSeries_neg_log hac₂) |>.tsum_eq]
  refine tsum_nonneg fun n ↦ ?_
  simp only [← ofReal_pow, div_natCast_re, ofReal_re, mul_pow, mul_re, ofReal_im, zero_mul,
    sub_zero]
  rcases n.eq_zero_or_pos with rfl | hn
  · simp
  · simp only [← mul_div_assoc, ← add_div]
    refine div_nonneg ?_ n.cast_nonneg
    rw [← pow_mul, pow_mul', sq, mul_re, ← sq, ← sq, ← sq_norm_sub_sq_re, norm_pow, hz]
    convert! (show 0 ≤ 2 * a ^ n * ((z ^ n).re + 1) ^ 2 by positivity) using 1
    ring

theorem re_log_comb_nonneg_zero {x : ℝ} (hx₀ : 0 ≤ x) (hx₁ : x < 1) {b : ℂ} (hb : ‖b‖ ≤ 1) :
    0 ≤ 3 * (-log (1 - (x : ℂ))).re + 4 * (-log (1 - 0 * (x : ℂ))).re + (-log (1 - b * x)).re := by
  have h1 : (-log (1 - (x : ℂ))).re = -Real.log (1 - x) := by
    rw [neg_re, show (1 : ℂ) - x = ((1 - x : ℝ) : ℂ) by push_cast; ring, Complex.log_ofReal_re]
  have h2 : (-log (1 - b * (x : ℂ))).re = -Real.log ‖1 - b * (x : ℂ)‖ := by rw [neg_re, Complex.log_re]
  have h3 : (-log (1 - 0 * (x : ℂ))).re = 0 := by simp
  rw [h1, h2, h3]
  have hlog1 : Real.log (1 - x) ≤ -x := by
    have := Real.log_le_sub_one_of_pos (by linarith : 0 < 1 - x); linarith
  have hbx : ‖b * (x : ℂ)‖ ≤ x := by
    rw [norm_mul, Complex.norm_of_nonneg hx₀]
    exact mul_le_of_le_one_left hx₀ hb
  have hnorm : ‖1 - b * (x : ℂ)‖ ≤ 1 + x := by
    calc ‖1 - b * (x : ℂ)‖ ≤ ‖(1 : ℂ)‖ + ‖b * (x : ℂ)‖ := norm_sub_le _ _
      _ ≤ 1 + x := by rw [norm_one]; linarith
  have hpos : 0 < ‖1 - b * (x : ℂ)‖ := by
    have := norm_sub_norm_le (1 : ℂ) (b * x)
    rw [norm_one] at this
    linarith
  have hlog2 : Real.log ‖1 - b * (x : ℂ)‖ ≤ x := by
    calc Real.log ‖1 - b * (x : ℂ)‖ ≤ Real.log (1 + x) := Real.log_le_log hpos hnorm
      _ ≤ x := by have := Real.log_le_sub_one_of_pos (by linarith : 0 < 1 + x); linarith
  linarith

theorem log_inv_one_sub {w : ℂ} (hw : ‖w‖ < 1) : log ((1 - w)⁻¹) = -log (1 - w) := by
  refine Complex.log_inv _ ?_
  rw [Ne, Complex.arg_eq_pi_iff, not_and_or]
  left
  have := abs_re_le_norm w
  have := le_abs_self w.re
  rw [Complex.sub_re, Complex.one_re]
  linarith

theorem termwise_nonneg {a b : {v : HeightOneSpectrum (𝓞 K) // v ∉ T} → ℂ}
    (hab : ∀ v, (‖a v‖ = 1 ∧ b v = a v ^ 2) ∨ (a v = 0 ∧ ‖b v‖ ≤ 1))
    {σ : ℝ} (hσ : 1 < σ) (v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T}) :
    0 ≤ 3 * (log ((1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹)).re
      + 4 * (log ((1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹)).re
      + (log ((1 - b v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹)).re := by
  set x : ℝ := ((Ideal.absNorm v.1.asIdeal : ℕ) : ℝ) ^ (-σ) with hx
  have hx₀ : 0 ≤ x := Real.rpow_nonneg (Nat.cast_nonneg _) _
  have hx₁ : x < 1 := rpow_neg_lt_one v.1 hσ
  have hxC : ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)) = (x : ℂ) := cpow_neg_ofReal_eq v.1 σ
  have hxn : ‖(x : ℂ)‖ < 1 := by rw [Complex.norm_of_nonneg hx₀]; exact hx₁
  have ha1 : ‖a v‖ ≤ 1 := by
    rcases hab v with ⟨h, -⟩ | ⟨h, -⟩
    · exact h.le
    · rw [h, norm_zero]; exact zero_le_one
  have hb1 : ‖b v‖ ≤ 1 := by
    rcases hab v with ⟨h, h'⟩ | ⟨-, h'⟩
    · rw [h', norm_pow, h, one_pow]
    · exact h'
  have hwa : ‖a v * (x : ℂ)‖ < 1 := by
    rw [norm_mul]; exact lt_of_le_of_lt (mul_le_of_le_one_left (norm_nonneg _) ha1) hxn
  have hwb : ‖b v * (x : ℂ)‖ < 1 := by
    rw [norm_mul]; exact lt_of_le_of_lt (mul_le_of_le_one_left (norm_nonneg _) hb1) hxn
  rw [hxC, log_inv_one_sub hxn, log_inv_one_sub hwa, log_inv_one_sub hwb]
  rcases hab v with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · rw [hb, mul_comm (a v), mul_comm (a v ^ 2)]
    exact re_log_comb_nonneg' hx₀ hx₁ ha
  · rw [ha]
    exact re_log_comb_nonneg_zero hx₀ hx₁ hb

theorem norm_tprod_eq_exp {c : {v : HeightOneSpectrum (𝓞 K) // v ∉ T} → ℂ} (hc : ∀ v, ‖c v‖ ≤ 1)
    {s : ℂ} (hs : 1 < s.re) :
    ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T}, (1 - c v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹‖
      = Real.exp (∑' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (log ((1 - c v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)).re) := by
  rw [tprod_eq_cexp hc hs, Complex.norm_exp, Complex.re_tsum (summable_log_inv_one_sub hc hs)]

theorem summable_re_log {c : {v : HeightOneSpectrum (𝓞 K) // v ∉ T} → ℂ} (hc : ∀ v, ‖c v‖ ≤ 1)
    {s : ℂ} (hs : 1 < s.re) :
    Summable fun v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T} =>
      (log ((1 - c v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)).re :=
  (Complex.hasSum_re (summable_log_inv_one_sub hc hs).hasSum).summable

theorem one_le_norm_prod {a b : {v : HeightOneSpectrum (𝓞 K) // v ∉ T} → ℂ}
    (hab : ∀ v, (‖a v‖ = 1 ∧ b v = a v ^ 2) ∨ (a v = 0 ∧ ‖b v‖ ≤ 1))
    {σ : ℝ} (hσ : 1 < σ) :
    1 ≤ ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ^ 3
        * ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ^ 4
        * ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - b v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ := by
  have hs : 1 < ((σ : ℂ)).re := by simpa using hσ
  have ha1 : ∀ v, ‖a v‖ ≤ 1 := fun v => by
    rcases hab v with ⟨h, -⟩ | ⟨h, -⟩
    · exact h.le
    · rw [h, norm_zero]; exact zero_le_one
  have hb1 : ∀ v, ‖b v‖ ≤ 1 := fun v => by
    rcases hab v with ⟨h, h'⟩ | ⟨-, h'⟩
    · rw [h', norm_pow, h, one_pow]
    · exact h'
  have h1 : ∀ v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T}, ‖(fun _ => (1 : ℂ)) v‖ ≤ 1 := fun v => by simp
  have hone : (∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹)
      = ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - (fun _ => (1 : ℂ)) v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹ :=
    tprod_congr fun v => by rw [one_mul]
  rw [hone, norm_tprod_eq_exp h1 hs, norm_tprod_eq_exp ha1 hs, norm_tprod_eq_exp hb1 hs,
    ← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add, Real.one_le_exp_iff]
  have S1 := summable_re_log h1 hs
  have Sa := summable_re_log ha1 hs
  have Sb := summable_re_log hb1 hs
  rw [← tsum_mul_left, ← tsum_mul_left, ← (S1.mul_left _).tsum_add (Sa.mul_left _),
    ← ((S1.mul_left _).add (Sa.mul_left _)).tsum_add Sb]
  refine tsum_nonneg fun v => ?_
  have := termwise_nonneg hab hσ v
  simp only [one_mul] at this ⊢
  push_cast
  linarith

end N2

end Ws41.EulerZeta
p2m_reactivate "P2MW.S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one.Ws41 P2MW.S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one.Ws41.EulerZeta"
p2m_reactivate "P2MW.S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one.Ws41"

end
p2m_reactivate "P2MW.S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one.Ws41 P2MW.S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one.Ws41.EulerZeta"

open IsDedekindDomain NumberField Filter Topology in
theorem solution (K : Type) [Field K] [NumberField K]
    (T : Finset (HeightOneSpectrum (𝓞 K)))
    (a b : {v : HeightOneSpectrum (𝓞 K) // v ∉ T} → ℂ)
    (hab : ∀ v, (‖a v‖ = 1 ∧ b v = a v ^ 2) ∨ (a v = 0 ∧ ‖b v‖ ≤ 1))
    (hζ : ∃ C δ : ℝ, 0 < δ ∧ ∀ σ : ℝ, 1 < σ → σ < 1 + δ →
      ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
        (1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ≤ C / (σ - 1))
    (ha : ∃ U ∈ 𝓝 (1 : ℂ), ∃ L : ℂ → ℂ, DifferentiableOn ℂ L U ∧
      ∀ s ∈ U, 1 < s.re →
        L s = ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)
    (hb : ∃ B δ : ℝ, 0 < δ ∧ ∀ σ : ℝ, 1 < σ → σ < 1 + δ →
      ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
        (1 - b v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ≤ B) :
    ¬ Tendsto
        (fun σ : ℝ => ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹)
        (𝓝[>] 1) (𝓝 0) := by
  intro h0
  obtain ⟨C, δ₁, hδ₁, hC⟩ := hζ
  obtain ⟨U, hU, L, hLd, hLE⟩ := ha
  obtain ⟨B, δ₂, hδ₂, hB⟩ := hb

  have ht1 : Tendsto (fun σ : ℝ => (σ : ℂ)) (𝓝 1) (𝓝 1) := by
    simpa using Complex.continuous_ofReal.tendsto (1 : ℝ)
  have heq : (fun σ : ℝ => L σ) =ᶠ[𝓝[>] (1 : ℝ)]
      (fun σ : ℝ => ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹) := by
    filter_upwards [nhdsWithin_le_nhds (ht1.eventually hU), self_mem_nhdsWithin] with σ h1 h2
    exact hLE _ h1 (by simpa using h2)
  have hlim : Tendsto (fun σ : ℝ => L σ) (𝓝[>] (1 : ℝ)) (𝓝 (L 1)) :=
    ((hLd.continuousOn.continuousAt hU).tendsto.comp ht1).mono_left nhdsWithin_le_nhds
  have hL1 : L 1 = 0 := tendsto_nhds_unique (hlim.congr' heq) h0
  obtain ⟨C', hC'0, hC'⟩ := ((hLd.differentiableAt hU).isBigO_sub).exists_pos
  have hev1 : ∀ᶠ σ : ℝ in 𝓝[>] (1 : ℝ),
      ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ≤ C' * (σ - 1) := by
    filter_upwards [nhdsWithin_le_nhds (ht1.eventually hC'.bound), heq, self_mem_nhdsWithin]
      with σ h1 h2 h3
    have h3' : 1 < σ := h3
    rw [hL1, sub_zero, h2, show (σ : ℂ) - 1 = ((σ - 1 : ℝ) : ℂ) by push_cast; ring, Complex.norm_real,
      Real.norm_of_nonneg (by linarith : (0 : ℝ) ≤ σ - 1)] at h1
    exact h1
  have hev2 : ∀ᶠ σ : ℝ in 𝓝[>] (1 : ℝ), σ ∈ Set.Ioo 1 (1 + min δ₁ δ₂) :=
    Ioo_mem_nhdsGT (by have := lt_min hδ₁ hδ₂; linarith)
  have hev3 : ∀ᶠ σ : ℝ in 𝓝[>] (1 : ℝ), C ^ 3 * C' ^ 4 * B * (σ - 1) < 1 := by
    have ht0 : Tendsto (fun σ : ℝ => C ^ 3 * C' ^ 4 * B * (σ - 1)) (𝓝 (1 : ℝ))
        (𝓝 (C ^ 3 * C' ^ 4 * B * (1 - 1))) := (tendsto_id.sub_const 1).const_mul _
    rw [sub_self, mul_zero] at ht0
    exact (ht0.mono_left nhdsWithin_le_nhds).eventually (gt_mem_nhds one_pos)
  obtain ⟨σ, h1, ⟨hσ1, hσδ⟩, h3⟩ := (hev1.and (hev2.and hev3)).exists
  have hσpos : 0 < σ - 1 := by linarith
  have hE1 := hC σ hσ1 (by linarith [min_le_left δ₁ δ₂])
  have hEb := hB σ hσ1 (by linarith [min_le_right δ₁ δ₂])
  have hC0 : 0 ≤ C := by
    by_contra h
    push Not at h
    have : C / (σ - 1) < 0 := div_neg_of_neg_of_pos h hσpos
    linarith [norm_nonneg (∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
        (1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹)]
  have hB0 : 0 ≤ B := (norm_nonneg _).trans hEb
  have key := Ws41.EulerZeta.one_le_norm_prod hab hσ1
  have hup : ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ^ 3
        * ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ^ 4
        * ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - b v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖
      ≤ (C / (σ - 1)) ^ 3 * (C' * (σ - 1)) ^ 4 * B :=
    mul_le_mul (mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hE1 3) (pow_le_pow_left₀ (norm_nonneg _) h1 4)
      (by positivity) (pow_nonneg (div_nonneg hC0 hσpos.le) 3)) hEb (norm_nonneg _)
      (mul_nonneg (pow_nonneg (div_nonneg hC0 hσpos.le) 3) (by positivity))
  have heqv : (C / (σ - 1)) ^ 3 * (C' * (σ - 1)) ^ 4 * B = C ^ 3 * C' ^ 4 * B * (σ - 1) := by
    field_simp
  linarith

end S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one
end P2MW

-- merged from Theorems/Thm_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one.lean
section
set_option autoImplicit false

open IsDedekindDomain NumberField Filter Topology

theorem NumberField.not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one (K : Type) [Field K] [NumberField K]
    (T : Finset (HeightOneSpectrum (𝓞 K)))
    (a b : {v : HeightOneSpectrum (𝓞 K) // v ∉ T} → ℂ)
    (hab : ∀ v, (‖a v‖ = 1 ∧ b v = a v ^ 2) ∨ (a v = 0 ∧ ‖b v‖ ≤ 1))
    (hζ : ∃ C δ : ℝ, 0 < δ ∧ ∀ σ : ℝ, 1 < σ → σ < 1 + δ →
      ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
        (1 - ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ≤ C / (σ - 1))
    (ha : ∃ U ∈ 𝓝 (1 : ℂ), ∃ L : ℂ → ℂ, DifferentiableOn ℂ L U ∧
      ∀ s ∈ U, 1 < s.re →
        L s = ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-s))⁻¹)
    (hb : ∃ B δ : ℝ, 0 < δ ∧ ∀ σ : ℝ, 1 < σ → σ < 1 + δ →
      ‖∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
        (1 - b v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹‖ ≤ B) :
    ¬ Tendsto
        (fun σ : ℝ => ∏' v : {v : HeightOneSpectrum (𝓞 K) // v ∉ T},
          (1 - a v * ((Ideal.absNorm v.1.asIdeal : ℕ) : ℂ) ^ (-(σ : ℂ)))⁻¹)
        (𝓝[>] 1) (𝓝 0) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_not_tendsto_tprod_eulerProduct_nhdsGT_one_nhds_zero_of_three_four_one.solution

end
