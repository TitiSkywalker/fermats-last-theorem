import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Lat
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LanglandsTunnell_TateLocal_exists_rational_clearedFE_finset_sum

set_option autoImplicit false

namespace RatFELinComb

theorem cpow_mul_pow_cpow_neg (q : ℂ) (hq : q ≠ 0) (s : ℂ) (mi m' : ℤ) (k : ℕ) (hk : mi + k = m') :
    q ^ ((m' : ℂ) * s) * (q ^ (-s)) ^ k = q ^ ((mi : ℂ) * s) := by
  subst hk
  rw [← Complex.cpow_nat_mul, ← Complex.cpow_add _ _ hq]
  congr 1
  push_cast
  ring

theorem cpow_neg_mul_pow_cpow (q : ℂ) (hq : q ≠ 0) (s : ℂ) (mi m' : ℤ) (k : ℕ) (hk : mi + k = m') :
    q ^ ((m' : ℂ) * (-s)) * (q ^ s) ^ k = q ^ ((mi : ℂ) * (-s)) := by
  subst hk
  rw [← Complex.cpow_nat_mul, ← Complex.cpow_add _ _ hq]
  congr 1
  push_cast
  ring

theorem exists_upper_int {ι : Type*} (S : Finset ι) (m : ι → ℤ) : ∃ m' : ℤ, ∀ i ∈ S, m i ≤ m' := by
  refine ⟨((S.sup fun i => (m i).toNat : ℕ) : ℤ), fun i hi => ?_⟩
  have h1 : (m i).toNat ≤ S.sup fun i => (m i).toNat := Finset.le_sup (f := fun i => (m i).toNat) hi
  have h2 : m i ≤ ((m i).toNat : ℤ) := Int.self_le_toNat _
  omega

theorem exists_upper_real {ι : Type*} (S : Finset ι) (σ : ι → ℝ) : ∃ σ' : ℝ, ∀ i ∈ S, σ i ≤ σ' :=
  ⟨∑ i ∈ S, |σ i|, fun i hi =>
    (le_abs_self _).trans (Finset.single_le_sum (f := fun j => |σ j|) (fun j _ => abs_nonneg _) hi)⟩

theorem exists_shift {ι : Type*} (S : Finset ι) (m : ι → ℤ) (m' : ℤ) (hm' : ∀ i ∈ S, m i ≤ m') :
    ∃ k : ι → ℕ, ∀ i ∈ S, m i + (k i : ℕ) = m' :=
  ⟨fun i => (m' - m i).toNat, fun i hi => by
    rw [Int.toNat_of_nonneg (sub_nonneg.mpr (hm' i hi))]
    omega⟩

end RatFELinComb

open RatFELinComb in
theorem solution
    (q : ℂ) (hq : q ≠ 0) (Γn Γd : Polynomial ℂ) (eΓ : ℤ)
    {ι : Type*} (S : Finset ι) (c : ι → ℂ) (Z Zd : ι → ℂ → ℂ)
    (P Pd Q Qd : ι → Polynomial ℂ) (m md : ι → ℤ) (σ σd : ι → ℝ)
    (hQ : ∀ i ∈ S, Q i ≠ 0) (hQd : ∀ i ∈ S, Qd i ≠ 0)
    (h1 : ∀ i ∈ S, ∀ s : ℂ, σ i < s.re →
      Z i s * (Q i).eval (q ^ (-s)) = q ^ ((m i : ℂ) * s) * (P i).eval (q ^ (-s)))
    (h2 : ∀ i ∈ S, ∀ s : ℂ, σd i < s.re →
      Zd i s * (Qd i).eval (q ^ (-s)) = q ^ ((md i : ℂ) * s) * (Pd i).eval (q ^ (-s)))
    (h3 : ∀ i ∈ S, ∀ s : ℂ,
      q ^ ((md i : ℂ) * s) * (Pd i).eval (q ^ (-s)) * (Q i).eval (q ^ s) * Γd.eval (q ^ (-s)) =
        Γn.eval (q ^ (-s)) * q ^ ((eΓ : ℂ) * s) * (q ^ ((m i : ℂ) * (-s)) * (P i).eval (q ^ s)) * (Qd i).eval (q ^ (-s))) :
    ∃ (P' Pd' Q' Qd' : Polynomial ℂ) (m' md' : ℤ) (σ' σd' : ℝ), Q' ≠ 0 ∧ Qd' ≠ 0 ∧
      (∀ i ∈ S, σ i ≤ σ' ∧ σd i ≤ σd') ∧
      (∀ s : ℂ, σ' < s.re →
        (∑ i ∈ S, c i * Z i s) * Q'.eval (q ^ (-s)) = q ^ ((m' : ℂ) * s) * P'.eval (q ^ (-s))) ∧
      (∀ s : ℂ, σd' < s.re →
        (∑ i ∈ S, c i * Zd i s) * Qd'.eval (q ^ (-s)) = q ^ ((md' : ℂ) * s) * Pd'.eval (q ^ (-s))) ∧
      (∀ s : ℂ,
        q ^ ((md' : ℂ) * s) * Pd'.eval (q ^ (-s)) * Q'.eval (q ^ s) * Γd.eval (q ^ (-s)) =
          Γn.eval (q ^ (-s)) * q ^ ((eΓ : ℂ) * s) * (q ^ ((m' : ℂ) * (-s)) * P'.eval (q ^ s)) * Qd'.eval (q ^ (-s))) := by
  classical
  obtain ⟨m', hm'⟩ := exists_upper_int S m
  obtain ⟨md', hmd'⟩ := exists_upper_int S md
  obtain ⟨σ', hσ'⟩ := exists_upper_real S σ
  obtain ⟨σd', hσd'⟩ := exists_upper_real S σd
  obtain ⟨k, hk⟩ := exists_shift S m m' hm'
  obtain ⟨kd, hkd⟩ := exists_shift S md md' hmd'
  refine ⟨∑ i ∈ S, Polynomial.C (c i) * Polynomial.X ^ k i * P i * ∏ j ∈ S.erase i, Q j,
    ∑ i ∈ S, Polynomial.C (c i) * Polynomial.X ^ kd i * Pd i * ∏ j ∈ S.erase i, Qd j,
    ∏ i ∈ S, Q i, ∏ i ∈ S, Qd i, m', md', σ', σd',
    Finset.prod_ne_zero_iff.mpr hQ, Finset.prod_ne_zero_iff.mpr hQd,
    fun i hi => ⟨hσ' i hi, hσd' i hi⟩, ?_, ?_, ?_⟩
  ·
    intro s hs
    simp only [Polynomial.eval_prod, Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_C, Polynomial.eval_X, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hsplit : ∏ j ∈ S, (Q j).eval (q ^ (-s)) = (Q i).eval (q ^ (-s)) * ∏ j ∈ S.erase i, (Q j).eval (q ^ (-s)) :=
      (Finset.mul_prod_erase S (fun j => (Q j).eval (q ^ (-s))) hi).symm
    rw [hsplit]
    have e1 := h1 i hi s (lt_of_le_of_lt (hσ' i hi) hs)
    have e2 := cpow_mul_pow_cpow_neg q hq s (m i) m' (k i) (hk i hi)
    linear_combination (c i * ∏ j ∈ S.erase i, (Q j).eval (q ^ (-s))) * e1 -
      (c i * (P i).eval (q ^ (-s)) * ∏ j ∈ S.erase i, (Q j).eval (q ^ (-s))) * e2
  ·
    intro s hs
    simp only [Polynomial.eval_prod, Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_C, Polynomial.eval_X, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hsplit : ∏ j ∈ S, (Qd j).eval (q ^ (-s)) = (Qd i).eval (q ^ (-s)) * ∏ j ∈ S.erase i, (Qd j).eval (q ^ (-s)) :=
      (Finset.mul_prod_erase S (fun j => (Qd j).eval (q ^ (-s))) hi).symm
    rw [hsplit]
    have e1 := h2 i hi s (lt_of_le_of_lt (hσd' i hi) hs)
    have e2 := cpow_mul_pow_cpow_neg q hq s (md i) md' (kd i) (hkd i hi)
    linear_combination (c i * ∏ j ∈ S.erase i, (Qd j).eval (q ^ (-s))) * e1 -
      (c i * (Pd i).eval (q ^ (-s)) * ∏ j ∈ S.erase i, (Qd j).eval (q ^ (-s))) * e2
  ·
    intro s
    simp only [Polynomial.eval_prod, Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_C, Polynomial.eval_X, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hsplitY : ∏ j ∈ S, (Q j).eval (q ^ s) = (Q i).eval (q ^ s) * ∏ j ∈ S.erase i, (Q j).eval (q ^ s) :=
      (Finset.mul_prod_erase S (fun j => (Q j).eval (q ^ s)) hi).symm
    have hsplitX : ∏ j ∈ S, (Qd j).eval (q ^ (-s)) = (Qd i).eval (q ^ (-s)) * ∏ j ∈ S.erase i, (Qd j).eval (q ^ (-s)) :=
      (Finset.mul_prod_erase S (fun j => (Qd j).eval (q ^ (-s))) hi).symm
    rw [hsplitY, hsplitX]
    have e3 := h3 i hi s
    have ek := cpow_mul_pow_cpow_neg q hq s (md i) md' (kd i) (hkd i hi)
    have ek' := cpow_neg_mul_pow_cpow q hq s (m i) m' (k i) (hk i hi)
    linear_combination
      (c i * (∏ j ∈ S.erase i, (Qd j).eval (q ^ (-s))) * (∏ j ∈ S.erase i, (Q j).eval (q ^ s)) *
          (Pd i).eval (q ^ (-s)) * (Q i).eval (q ^ s) * Γd.eval (q ^ (-s))) * ek +
      (c i * (∏ j ∈ S.erase i, (Qd j).eval (q ^ (-s))) * (∏ j ∈ S.erase i, (Q j).eval (q ^ s))) * e3 -
      (c i * (∏ j ∈ S.erase i, (Qd j).eval (q ^ (-s))) * (∏ j ∈ S.erase i, (Q j).eval (q ^ s)) *
          Γn.eval (q ^ (-s)) * q ^ ((eΓ : ℂ) * s) * (P i).eval (q ^ s) * (Qd i).eval (q ^ (-s))) * ek'

end S_LanglandsTunnell_TateLocal_exists_rational_clearedFE_finset_sum
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_TateLocal_exists_rational_clearedFE_finset_sum.lean
section
set_option autoImplicit false

theorem LanglandsTunnell.TateLocal.exists_rational_clearedFE_finset_sum
    (q : ℂ) (hq : q ≠ 0) (Γn Γd : Polynomial ℂ) (eΓ : ℤ)
    {ι : Type*} (S : Finset ι) (c : ι → ℂ) (Z Zd : ι → ℂ → ℂ)
    (P Pd Q Qd : ι → Polynomial ℂ) (m md : ι → ℤ) (σ σd : ι → ℝ)
    (hQ : ∀ i ∈ S, Q i ≠ 0) (hQd : ∀ i ∈ S, Qd i ≠ 0)
    (h1 : ∀ i ∈ S, ∀ s : ℂ, σ i < s.re →
      Z i s * (Q i).eval (q ^ (-s)) = q ^ ((m i : ℂ) * s) * (P i).eval (q ^ (-s)))
    (h2 : ∀ i ∈ S, ∀ s : ℂ, σd i < s.re →
      Zd i s * (Qd i).eval (q ^ (-s)) = q ^ ((md i : ℂ) * s) * (Pd i).eval (q ^ (-s)))
    (h3 : ∀ i ∈ S, ∀ s : ℂ,
      q ^ ((md i : ℂ) * s) * (Pd i).eval (q ^ (-s)) * (Q i).eval (q ^ s) * Γd.eval (q ^ (-s)) =
        Γn.eval (q ^ (-s)) * q ^ ((eΓ : ℂ) * s) * (q ^ ((m i : ℂ) * (-s)) * (P i).eval (q ^ s)) * (Qd i).eval (q ^ (-s))) :
    ∃ (P' Pd' Q' Qd' : Polynomial ℂ) (m' md' : ℤ) (σ' σd' : ℝ), Q' ≠ 0 ∧ Qd' ≠ 0 ∧
      (∀ i ∈ S, σ i ≤ σ' ∧ σd i ≤ σd') ∧
      (∀ s : ℂ, σ' < s.re →
        (∑ i ∈ S, c i * Z i s) * Q'.eval (q ^ (-s)) = q ^ ((m' : ℂ) * s) * P'.eval (q ^ (-s))) ∧
      (∀ s : ℂ, σd' < s.re →
        (∑ i ∈ S, c i * Zd i s) * Qd'.eval (q ^ (-s)) = q ^ ((md' : ℂ) * s) * Pd'.eval (q ^ (-s))) ∧
      (∀ s : ℂ,
        q ^ ((md' : ℂ) * s) * Pd'.eval (q ^ (-s)) * Q'.eval (q ^ s) * Γd.eval (q ^ (-s)) =
          Γn.eval (q ^ (-s)) * q ^ ((eΓ : ℂ) * s) * (q ^ ((m' : ℂ) * (-s)) * P'.eval (q ^ s)) * Qd'.eval (q ^ (-s))) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_TateLocal_exists_rational_clearedFE_finset_sum.solution

end
