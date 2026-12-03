import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.UniformSpace
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_isAdicComplete_adicCompletionIntegers

set_option autoImplicit false
universe u v
open IsDedekindDomain
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

theorem solution
    {R : Type u} [CommRing R] [IsDedekindDomain R] (K : Type v) [Field K] [Algebra R K] [IsFractionRing R K]
    (v : HeightOneSpectrum R) :
    IsAdicComplete (IsLocalRing.maximalIdeal (v.adicCompletionIntegers K)) (v.adicCompletionIntegers K) := by
  classical
  have hv : (Valued.v : Valuation (v.adicCompletion K) (WithZero (Multiplicative ℤ))).Integers (v.adicCompletionIntegers K) :=
    Valuation.valuationSubring.integers _
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible (v.adicCompletionIntegers K)
  have hball : ∀ n : ℕ, ((IsLocalRing.maximalIdeal (v.adicCompletionIntegers K) ^ n : Ideal (v.adicCompletionIntegers K)) :
      Set (v.adicCompletionIntegers K)) = {y : v.adicCompletionIntegers K | Valued.v (y : v.adicCompletion K) ≤ Valued.v (ϖ : v.adicCompletion K) ^ n} :=
    fun n => hv.maximalIdeal_pow_eq_setOf_le_v_algebraMap_pow hϖ n
  have hmem : ∀ (n : ℕ) (y : v.adicCompletionIntegers K), y ∈ IsLocalRing.maximalIdeal (v.adicCompletionIntegers K) ^ n ↔
      Valued.v (y : v.adicCompletion K) ≤ Valued.v (ϖ : v.adicCompletion K) ^ n := fun n y => by
    rw [← SetLike.mem_coe, hball n]; rfl
  have hsmod : ∀ (n : ℕ) (x y : v.adicCompletionIntegers K),
      x ≡ y [SMOD (IsLocalRing.maximalIdeal (v.adicCompletionIntegers K) ^ n • ⊤ : Submodule (v.adicCompletionIntegers K) (v.adicCompletionIntegers K))] ↔
        Valued.v ((x : v.adicCompletion K) - y) ≤ Valued.v (ϖ : v.adicCompletion K) ^ n := by
    intro n x y
    rw [SModEq.sub_mem, smul_eq_mul, Ideal.mul_top, hmem]
    rfl
  have hvϖ0 : Valued.v (ϖ : v.adicCompletion K) ≠ 0 := by
    rw [Valuation.ne_zero_iff]
    intro h; apply hϖ.ne_zero; exact Subtype.ext h
  have hvϖ1 : Valued.v (ϖ : v.adicCompletion K) < 1 := hv.valuation_irreducible_lt_one hϖ

  have hsmall : ∀ γ : WithZero (Multiplicative ℤ), γ ≠ 0 → ∃ n : ℕ, Valued.v (ϖ : v.adicCompletion K) ^ n < γ := by
    intro γ hγ
    set t := Valued.v (ϖ : v.adicCompletion K) with ht
    have hlt : WithZero.log t < 0 := by
      rw [← WithZero.exp_lt_exp (G := ℤ) (a := WithZero.log t), WithZero.exp_log hvϖ0, WithZero.exp_zero]
      exact hvϖ1
    refine ⟨(WithZero.log γ).natAbs + 1, ?_⟩
    rw [← WithZero.exp_log hvϖ0, ← WithZero.exp_nsmul]
    conv_rhs => rw [← WithZero.exp_log hγ]
    rw [WithZero.exp_lt_exp]
    have hle := Int.le_natAbs (a := -WithZero.log γ)
    rw [Int.natAbs_neg] at hle
    rw [nsmul_eq_mul]
    have h1 : (((WithZero.log γ).natAbs + 1 : ℕ) : ℤ) * WithZero.log t ≤ (((WithZero.log γ).natAbs + 1 : ℕ) : ℤ) * (-1) :=
      Int.mul_le_mul_of_nonneg_left (by omega) (by positivity)
    push_cast at h1 hle ⊢
    linarith
  refine { haus' := fun x hx => ?_, prec' := fun f hf => ?_ }
  ·
    apply Subtype.ext
    show (x : v.adicCompletion K) = 0
    rw [← (Valued.v : Valuation (v.adicCompletion K) (WithZero (Multiplicative ℤ))).zero_iff]
    by_contra h0
    obtain ⟨n, hn⟩ := hsmall _ h0
    have := (hsmod n x 0).1 (hx n)
    rw [ZeroMemClass.coe_zero, sub_zero] at this
    exact absurd (lt_of_le_of_lt this hn) (lt_irrefl _)
  ·
    let g : ℕ → v.adicCompletion K := fun n => (f n : v.adicCompletion K)
    have hfg : ∀ {m n : ℕ}, m ≤ n → Valued.v (g m - g n) ≤ Valued.v (ϖ : v.adicCompletion K) ^ m :=
      fun {m n} hmn => (hsmod m (f m) (f n)).1 (hf hmn)
    have hcauchy : CauchySeq g := by
      rw [(Valued.hasBasis_uniformity (v.adicCompletion K) (WithZero (Multiplicative ℤ))).cauchySeq_iff]
      intro γ _
      obtain ⟨N, hN⟩ := hsmall (MonoidWithZeroHom.ValueGroup₀.embedding γ.1) (by
        intro h0
        exact γ.ne_zero (MonoidWithZeroHom.ValueGroup₀.embedding_strictMono.injective (h0.trans (map_zero _).symm)))
      refine ⟨N, fun m hm n hn => ?_⟩
      show Valued.v.restrict (g n - g m) < γ.1
      rw [Valuation.restrict_lt_iff_lt_embedding, Valuation.map_sub_swap]
      calc Valued.v (g m - g n) = Valued.v (g m - g N + (g N - g n)) := by rw [sub_add_sub_cancel]
        _ ≤ max (Valued.v (g m - g N)) (Valued.v (g N - g n)) := Valuation.map_add _ _ _
        _ ≤ Valued.v (ϖ : v.adicCompletion K) ^ N := by
            refine max_le ?_ (hfg hn)
            rw [Valuation.map_sub_swap]; exact hfg hm
        _ < _ := hN
    obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete hcauchy

    have hclosed : ∀ (c : WithZero (Multiplicative ℤ)) (a : v.adicCompletion K), IsClosed {y : v.adicCompletion K | Valued.v (a - y) ≤ c} := by
      intro c a
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      simp only [Set.mem_compl_iff, Set.mem_setOf_eq, not_le] at hy
      rw [Valued.mem_nhds]
      have hy0 : Valued.v (a - y) ≠ 0 := ne_of_gt (lt_of_le_of_lt zero_le' hy)
      refine ⟨Units.mk0 (Valued.v.restrict (a - y)) (fun h => hy0 ((Valuation.restrict_eq_zero_iff Valued.v).1 h)), fun z hz => ?_⟩
      simp only [Set.mem_setOf_eq, Units.val_mk0, Valuation.restrict_lt_iff] at hz
      simp only [Set.mem_compl_iff, Set.mem_setOf_eq, not_le]
      have : Valued.v (a - z) = Valued.v (a - y) := by
        have h := Valuation.map_add_eq_of_lt_left Valued.v (x := a - y) (y := -(z - y)) (by rwa [Valuation.map_neg])
        rwa [← sub_eq_add_neg, sub_sub_sub_cancel_right] at h
      rwa [this]
    have hLmem : ∀ n : ℕ, Valued.v (g n - L) ≤ Valued.v (ϖ : v.adicCompletion K) ^ n := by
      intro n
      have hev : ∀ᶠ m in Filter.atTop, g m ∈ {y : v.adicCompletion K | Valued.v (g n - y) ≤ Valued.v (ϖ : v.adicCompletion K) ^ n} :=
        Filter.eventually_atTop.2 ⟨n, fun m hm => hfg hm⟩
      exact (hclosed _ (g n)).mem_of_tendsto hL hev
    have hL1 : Valued.v L ≤ 1 := by
      have h0 := hLmem 0
      rw [pow_zero] at h0
      calc Valued.v L = Valued.v (g 0 - (g 0 - L)) := by rw [sub_sub_cancel]
        _ ≤ max (Valued.v (g 0)) (Valued.v (g 0 - L)) := Valuation.map_sub _ _ _
        _ ≤ 1 := max_le (f 0).2 h0
    refine ⟨⟨L, hL1⟩, fun n => ?_⟩
    rw [hsmod]
    exact hLmem n

end S_IsDedekindDomain_HeightOneSpectrum_isAdicComplete_adicCompletionIntegers
end P2MW

-- merged from Theorems/Thm_IsDedekindDomain_HeightOneSpectrum_isAdicComplete_adicCompletionIntegers.lean
section
set_option autoImplicit false
universe u v
open IsDedekindDomain
theorem IsDedekindDomain.HeightOneSpectrum.isAdicComplete_adicCompletionIntegers
    {R : Type u} [CommRing R] [IsDedekindDomain R] (K : Type v) [Field K] [Algebra R K] [IsFractionRing R K]
    (v : HeightOneSpectrum R) :
    IsAdicComplete (IsLocalRing.maximalIdeal (v.adicCompletionIntegers K)) (v.adicCompletionIntegers K) := by p2m_exact_reverting @_root_.P2MW.S_IsDedekindDomain_HeightOneSpectrum_isAdicComplete_adicCompletionIntegers.solution

end
