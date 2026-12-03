import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_NumberField_AdelicHaar
import P2M.Util

namespace P2MW.S_NumberField_AdicCompletion_exists_isCompact_forall_setOf_le_norm_pow_le_subset_smul

set_option autoImplicit false

open NumberField IsDedekindDomain
open scoped Pointwise

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (n : ℕ) (hn : 0 < n) (R : ℝ) (hR : 0 < R) :
    ∃ B : Set (v.adicCompletion K), IsCompact B ∧ (0 : v.adicCompletion K) ∉ B ∧
      ∀ a : ℝ, 0 < a → ∃ x₀ : v.adicCompletion K, x₀ ≠ 0 ∧
        {x : v.adicCompletion K | a ≤ ‖x‖ ^ n ∧ ‖x‖ ^ n ≤ a * R} ⊆ x₀ • B := by
  haveI : ProperSpace (v.adicCompletion K) := NumberField.AdelicHaar.properSpace_adicCompletion (𝓞 K) K v
  refine ⟨{y : v.adicCompletion K | R⁻¹ ≤ ‖y‖ ^ n ∧ ‖y‖ ^ n ≤ R}, ?_, ?_, ?_⟩
  · have hcl : IsClosed {y : v.adicCompletion K | R⁻¹ ≤ ‖y‖ ^ n ∧ ‖y‖ ^ n ≤ R} :=
      (isClosed_le continuous_const (continuous_norm.pow n)).inter
        (isClosed_le (continuous_norm.pow n) continuous_const)
    refine (isCompact_closedBall (0 : v.adicCompletion K) (max R 1)).of_isClosed_subset hcl ?_
    rintro y ⟨-, hy⟩
    rw [Metric.mem_closedBall, dist_zero_right]
    by_contra h
    push Not at h
    have h1 : 1 < ‖y‖ := (le_max_right _ _).trans_lt h
    have h2 : ‖y‖ ≤ ‖y‖ ^ n := le_self_pow₀ h1.le hn.ne'
    linarith [le_max_left R 1]
  · rintro ⟨h, -⟩
    rw [norm_zero, zero_pow hn.ne'] at h
    exact absurd h (not_le.2 (inv_pos.2 hR))
  · intro a ha
    by_cases hex : ∃ x₀ : v.adicCompletion K, a ≤ ‖x₀‖ ^ n ∧ ‖x₀‖ ^ n ≤ a * R
    · obtain ⟨x₀, h₀, h₀'⟩ := hex
      have hx₀ : x₀ ≠ 0 := by
        rintro rfl
        rw [norm_zero, zero_pow hn.ne'] at h₀
        linarith
      have hx₀n : 0 < ‖x₀‖ ^ n := pow_pos (norm_pos_iff.2 hx₀) n
      refine ⟨x₀, hx₀, fun x hx => ?_⟩
      obtain ⟨hx, hx'⟩ := hx
      refine Set.mem_smul_set.2 ⟨x₀⁻¹ * x, ⟨?_, ?_⟩, by rw [smul_eq_mul, mul_inv_cancel_left₀ hx₀]⟩
      · rw [norm_mul, norm_inv, mul_pow, inv_pow, ← div_eq_inv_mul, le_div_iff₀ hx₀n]
        calc R⁻¹ * ‖x₀‖ ^ n ≤ R⁻¹ * (a * R) := mul_le_mul_of_nonneg_left h₀' (inv_nonneg.2 hR.le)
          _ = a := by field_simp
          _ ≤ ‖x‖ ^ n := hx
      · rw [norm_mul, norm_inv, mul_pow, inv_pow, ← div_eq_inv_mul, div_le_iff₀ hx₀n]
        calc ‖x‖ ^ n ≤ a * R := hx'
          _ ≤ ‖x₀‖ ^ n * R := mul_le_mul_of_nonneg_right h₀ hR.le
          _ = R * ‖x₀‖ ^ n := mul_comm _ _
    · exact ⟨1, one_ne_zero, fun x hx => (hex ⟨x, hx⟩).elim⟩

end S_NumberField_AdicCompletion_exists_isCompact_forall_setOf_le_norm_pow_le_subset_smul
end P2MW

-- merged from Theorems/Thm_NumberField_AdicCompletion_exists_isCompact_forall_setOf_le_norm_pow_le_subset_smul.lean
section
attribute [-instance] NumberField.AdelicHaar.locallyCompactSpace_adeleRing NumberField.AdelicHaar.finite_residueField_adicCompletionIntegers NumberField.AdelicHaar.locallyCompactSpace_gl_adeleRing NumberField.AdelicHaar.locallyCompactSpace_finiteAdeleRing NumberField.AdelicHaar.compactSpace_adicCompletionIntegers NumberField.AdelicHaar.t2Space_finiteAdeleRing NumberField.AdelicHaar.t2Space_matrix_adeleRing NumberField.AdelicHaar.t2Space_adeleRing NumberField.AdelicHaar.fact_isOpen_adicCompletionIntegers NumberField.AdelicHaar.t2Space_gl_adeleRing NumberField.AdelicHaar.locallyCompactSpace_matrix_adeleRing NumberField.AdelicHaar.t2Space_infiniteAdeleRing NumberField.AdelicHaar.properSpace_adicCompletion

set_option autoImplicit false

open NumberField IsDedekindDomain
open scoped Pointwise

theorem NumberField.AdicCompletion.exists_isCompact_forall_setOf_le_norm_pow_le_subset_smul
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (n : ℕ) (hn : 0 < n) (R : ℝ) (hR : 0 < R) :
    ∃ B : Set (v.adicCompletion K), IsCompact B ∧ (0 : v.adicCompletion K) ∉ B ∧
      ∀ a : ℝ, 0 < a → ∃ x₀ : v.adicCompletion K, x₀ ≠ 0 ∧
        {x : v.adicCompletion K | a ≤ ‖x‖ ^ n ∧ ‖x‖ ^ n ≤ a * R} ⊆ x₀ • B := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdicCompletion_exists_isCompact_forall_setOf_le_norm_pow_le_subset_smul.solution

end
