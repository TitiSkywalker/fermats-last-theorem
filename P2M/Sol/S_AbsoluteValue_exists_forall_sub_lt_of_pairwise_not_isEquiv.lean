import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Fintype.WithTopBot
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
import Mathlib.Order.Quotient
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AbsoluteValue_exists_forall_sub_lt_of_pairwise_not_isEquiv

set_option autoImplicit false

theorem solution {K : Type*} [Field K] {ι : Type*} [Finite ι]
    {v : ι → AbsoluteValue K ℝ} (hv : ∀ i, (v i).IsNontrivial) (hne : Pairwise fun i j => ¬(v i).IsEquiv (v j))
    (a : ι → K) {ε : ℝ} (hε : 0 < ε) : ∃ x : K, ∀ i, v i (x - a i) < ε := by
  classical
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨0, fun i => isEmptyElim i⟩
  haveI := Fintype.ofFinite ι

  choose b hb using fun i => AbsoluteValue.exists_one_lt_lt_one_pi_of_not_isEquiv hv hne i
  have hb0 : ∀ i, b i ≠ 0 := by
    intro i h0
    have h1 := (hb i).1
    rw [h0, map_zero] at h1
    exact absurd h1 (by norm_num)

  set θ : ι → ℕ → K := fun i n => 1 / (1 + (b i)⁻¹ ^ n) with hθ
  have hθ0 : ∀ i j, j ≠ i → Filter.Tendsto (fun n => v j (θ i n)) Filter.atTop (nhds 0) := by
    intro i j hji
    have h1 : 1 < v j (b i)⁻¹ := by
      rw [map_inv₀, one_lt_inv₀ ((v j).pos (hb0 i))]
      exact (hb i).2 j hji
    exact AbsoluteValue.tendsto_div_one_add_pow_nhds_zero h1
  have hθ1 : ∀ i, Filter.Tendsto (fun n => v i (θ i n - 1)) Filter.atTop (nhds 0) := by
    intro i
    have h1 : 1 < v i (b i) := (hb i).1
    have hvinv : v i (b i)⁻¹ < 1 := by
      rw [map_inv₀]; exact inv_lt_one_of_one_lt₀ h1
    have hlim : Filter.Tendsto (fun n => v i (1 / (1 + b i ^ n))) Filter.atTop (nhds 0) :=
      AbsoluteValue.tendsto_div_one_add_pow_nhds_zero h1
    refine hlim.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 1] with n hn

    have hden : 1 + b i ^ n ≠ 0 := by
      intro h0
      have h2 : v i (b i ^ n) = 1 := by rw [eq_neg_of_add_eq_zero_right h0, (v i).map_neg, (v i).map_one]
      rw [map_pow] at h2
      have h3 : 1 < v i (b i) ^ n := one_lt_pow₀ h1 (by omega)
      linarith
    have hden' : 1 + (b i)⁻¹ ^ n ≠ 0 := by
      intro h0
      have h2 : v i ((b i)⁻¹ ^ n) = 1 := by rw [eq_neg_of_add_eq_zero_right h0, (v i).map_neg, (v i).map_one]
      rw [map_pow] at h2
      have h3 : v i (b i)⁻¹ ^ n < 1 := pow_lt_one₀ (apply_nonneg _ _) hvinv (by omega)
      linarith
    have hid : θ i n - 1 = -(1 / (1 + b i ^ n)) := by
      have h3 : b i ^ n + 1 ≠ 0 := by rwa [add_comm]
      have hcn : b i ^ n ≠ 0 := pow_ne_zero _ (hb0 i)
      have hden'' : 1 + (b i ^ n)⁻¹ ≠ 0 := by rwa [← inv_pow]
      have h4 : (b i ^ n)⁻¹ + 1 ≠ 0 := by rwa [add_comm]
      simp only [hθ]
      rw [inv_pow]
      field_simp
      ring
    rw [hid, (v i).map_neg]

  let xs : ℕ → K := fun n => ∑ i, θ i n * a i
  have hest : ∀ j n, v j (xs n - a j)
      ≤ v j (θ j n - 1) * v j (a j) + ∑ i ∈ Finset.univ.erase j, v j (θ i n) * v j (a i) := by
    intro j n
    have hsplit : xs n - a j = (θ j n - 1) * a j + ∑ i ∈ Finset.univ.erase j, θ i n * a i := by
      simp only [xs]
      rw [← Finset.add_sum_erase Finset.univ (fun i => θ i n * a i) (Finset.mem_univ j)]
      ring
    rw [hsplit]
    refine ((v j).add_le _ _).trans ?_
    rw [map_mul]
    refine add_le_add le_rfl ?_
    refine ((v j).sum_le _ _).trans ?_
    simp only [map_mul]
    exact le_rfl
  have hlim : ∀ j, Filter.Tendsto (fun n => v j (xs n - a j)) Filter.atTop (nhds 0) := by
    intro j
    have hR : Filter.Tendsto (fun n => v j (θ j n - 1) * v j (a j)
        + ∑ i ∈ Finset.univ.erase j, v j (θ i n) * v j (a i)) Filter.atTop (nhds 0) := by
      have h1 := (hθ1 j).mul_const (v j (a j))
      have h2 : Filter.Tendsto (fun n => ∑ i ∈ Finset.univ.erase j, v j (θ i n) * v j (a i))
          Filter.atTop (nhds (∑ i ∈ Finset.univ.erase j, 0 * v j (a i))) :=
        tendsto_finsetSum _ fun i hi => (hθ0 i j (Finset.ne_of_mem_erase hi).symm).mul_const _
      simpa using h1.add h2
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hR
      (fun n => apply_nonneg _ _) (fun n => hest j n)
  have hev : ∀ᶠ n in Filter.atTop, ∀ j, v j (xs n - a j) < ε :=
    Filter.eventually_all.2 fun j => (hlim j).eventually (gt_mem_nhds hε)
  obtain ⟨n, hn⟩ := hev.exists
  exact ⟨xs n, hn⟩

end S_AbsoluteValue_exists_forall_sub_lt_of_pairwise_not_isEquiv
end P2MW

-- merged from Theorems/Thm_AbsoluteValue_exists_forall_sub_lt_of_pairwise_not_isEquiv.lean
section
set_option autoImplicit false
theorem AbsoluteValue.exists_forall_sub_lt_of_pairwise_not_isEquiv {K : Type*} [Field K] {ι : Type*} [Finite ι]
    {v : ι → AbsoluteValue K ℝ} (hv : ∀ i, (v i).IsNontrivial) (hne : Pairwise fun i j => ¬(v i).IsEquiv (v j))
    (a : ι → K) {ε : ℝ} (hε : 0 < ε) : ∃ x : K, ∀ i, v i (x - a i) < ε := by p2m_exact_reverting @_root_.P2MW.S_AbsoluteValue_exists_forall_sub_lt_of_pairwise_not_isEquiv.solution

end
