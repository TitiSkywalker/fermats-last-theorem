import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_subalgebra_eq_bot_or_eq_top

set_option autoImplicit false

theorem solution
    {R K : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    [Field K] [Algebra R K] [IsFractionRing R K] (S : Subalgebra R K) :
    S = ⊥ ∨ S = ⊤ := by
  classical
  by_cases h : S ≤ ⊥
  · exact Or.inl (le_antisymm h bot_le)
  right
  obtain ⟨x, hxS, hxbot⟩ := Set.not_subset.mp h
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible R
  have hinj : Function.Injective (algebraMap R K) := IsFractionRing.injective R K
  have hne : ∀ {r : R}, r ≠ 0 → algebraMap R K r ≠ 0 := fun hr h0 =>
    hr (hinj (h0.trans (map_zero _).symm))
  have hϖ0 : algebraMap R K ϖ ≠ 0 := hne hϖ.ne_zero

  have hinv : (algebraMap R K ϖ)⁻¹ ∈ S := by
    obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := R) x
    have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
    have ha0 : a ≠ 0 := by
      rintro rfl
      apply hxbot
      rw [map_zero, zero_div]
      exact Subalgebra.zero_mem _
    obtain ⟨m, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible ha0 hϖ
    obtain ⟨n, v, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hb0 hϖ
    have hB : algebraMap R K ((v : R) * ϖ ^ n) ≠ 0 := hne hb0
    have hmn : m < n := by
      by_contra hle
      push Not at hle
      apply hxbot
      rw [SetLike.mem_coe, Algebra.mem_bot]
      refine ⟨(u : R) * ((v⁻¹ : Rˣ) : R) * ϖ ^ (m - n), ?_⟩
      rw [eq_div_iff hB, ← map_mul]
      congr 1
      calc (u : R) * ((v⁻¹ : Rˣ) : R) * ϖ ^ (m - n) * ((v : R) * ϖ ^ n)
          = (u : R) * (((v⁻¹ : Rˣ) : R) * (v : R)) * (ϖ ^ (m - n) * ϖ ^ n) := by ring
        _ = (u : R) * ϖ ^ m := by rw [Units.inv_mul, mul_one, ← pow_add, Nat.sub_add_cancel hle]
    set c : R := (v : R) * ((u⁻¹ : Rˣ) : R) * ϖ ^ (n - m - 1) with hc
    have key : algebraMap R K ϖ * (algebraMap R K c * algebraMap R K ((u : R) * ϖ ^ m)) =
        algebraMap R K ((v : R) * ϖ ^ n) := by
      rw [← map_mul, ← map_mul]
      congr 1
      calc ϖ * ((v : R) * ((u⁻¹ : Rˣ) : R) * ϖ ^ (n - m - 1) * ((u : R) * ϖ ^ m))
          = (v : R) * (((u⁻¹ : Rˣ) : R) * (u : R)) * (ϖ ^ 1 * ϖ ^ (n - m - 1) * ϖ ^ m) := by ring
        _ = (v : R) * ϖ ^ n := by
          rw [Units.inv_mul, mul_one, ← pow_add, ← pow_add]
          congr 2
          omega
    have key' : algebraMap R K c * algebraMap R K ((u : R) * ϖ ^ m) =
        (algebraMap R K ϖ)⁻¹ * algebraMap R K ((v : R) * ϖ ^ n) :=
      (eq_inv_mul_iff_mul_eq₀ hϖ0).mpr key
    have : (algebraMap R K ϖ)⁻¹ =
        algebraMap R K c * (algebraMap R K ((u : R) * ϖ ^ m) / algebraMap R K ((v : R) * ϖ ^ n)) := by
      rw [← mul_div_assoc, key', mul_div_cancel_right₀ _ hB]
    rw [this]
    exact S.mul_mem (S.algebraMap_mem c) hxS

  rw [eq_top_iff]
  rintro y -
  obtain ⟨c, d, hd, rfl⟩ := IsFractionRing.div_surjective (A := R) y
  obtain ⟨e, w, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible (nonZeroDivisors.ne_zero hd) hϖ
  have hB : algebraMap R K ((w : R) * ϖ ^ e) ≠ 0 := hne (nonZeroDivisors.ne_zero hd)
  have : algebraMap R K c / algebraMap R K ((w : R) * ϖ ^ e) =
      algebraMap R K (c * ((w⁻¹ : Rˣ) : R)) * ((algebraMap R K ϖ)⁻¹) ^ e := by
    rw [div_eq_iff hB, map_mul, map_mul, map_pow, inv_pow]
    symm
    calc algebraMap R K c * algebraMap R K ((w⁻¹ : Rˣ) : R) * (algebraMap R K ϖ ^ e)⁻¹ *
          (algebraMap R K (w : R) * algebraMap R K ϖ ^ e)
        = algebraMap R K c * (algebraMap R K ((w⁻¹ : Rˣ) : R) * algebraMap R K (w : R)) *
            ((algebraMap R K ϖ ^ e)⁻¹ * algebraMap R K ϖ ^ e) := by ring
      _ = algebraMap R K c := by
          rw [← map_mul, Units.inv_mul, map_one, mul_one, inv_mul_cancel₀ (pow_ne_zero _ hϖ0), mul_one]
  rw [this]
  exact S.mul_mem (S.algebraMap_mem _) (S.pow_mem hinv e)

end S_IsDiscreteValuationRing_subalgebra_eq_bot_or_eq_top
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_subalgebra_eq_bot_or_eq_top.lean
section
theorem IsDiscreteValuationRing.subalgebra_eq_bot_or_eq_top
    {R K : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    [Field K] [Algebra R K] [IsFractionRing R K] (S : Subalgebra R K) :
    S = ⊥ ∨ S = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_subalgebra_eq_bot_or_eq_top.solution

end
