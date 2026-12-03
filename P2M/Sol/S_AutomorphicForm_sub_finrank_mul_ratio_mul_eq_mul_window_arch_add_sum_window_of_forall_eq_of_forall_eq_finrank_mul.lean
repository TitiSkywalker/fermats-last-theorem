import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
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

namespace P2MW.S_AutomorphicForm_sub_finrank_mul_ratio_mul_eq_mul_window_arch_add_sum_window_of_forall_eq_of_forall_eq_finrank_mul

set_option autoImplicit false

open NumberField IsDedekindDomain
theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [DecidableEq (HeightOneSpectrum (𝓞 K))]
    (SK T : Finset (HeightOneSpectrum (𝓞 K))) (hST : SK ⊆ T)

    (cG cT cG' cT' : ℝ) (hcG : 0 < cG) (hcT : 0 < cT) (hcG' : 0 < cG') (hcT' : 0 < cT')

    (Ia' Ja' Ia Ja : ℂ) (Iv' Jv' Iv Jv : HeightOneSpectrum (𝓞 K) → ℂ)

    (J' J : ℂ)
    (hJ' : J' = cG' * cT'⁻¹ * (Ja' * ∏ v ∈ T, Iv' v + Ia' * ∑ v ∈ T, Jv' v * ∏ u ∈ T.erase v, Iv' u))
    (hJ : J = cG * cT⁻¹ * (Ja * ∏ v ∈ T, Iv v + Ia * ∑ v ∈ T, Jv v * ∏ u ∈ T.erase v, Iv u))

    (hIa : Ia' = Ia) (hIv : ∀ v ∈ T, Iv' v = Iv v)
    (hJv : ∀ v ∈ T, v ∉ SK → Jv' v = (Module.finrank K L : ℂ) * Jv v) :
    J' - (Module.finrank K L : ℂ) * (((cG' * cT) / (cG * cT') : ℝ) : ℂ) * J =
      ((cG' * cT'⁻¹ : ℝ) : ℂ) *
        ((Ja' - (Module.finrank K L : ℂ) * Ja) * ∏ v ∈ T, Iv v +
          Ia * ∑ v ∈ SK, (Jv' v - (Module.finrank K L : ℂ) * Jv v) * ∏ u ∈ T.erase v, Iv u) := by
  classical
  set ℓ : ℂ := (Module.finrank K L : ℂ) with hℓ
  have hcG0 : (cG : ℂ) ≠ 0 := by exact_mod_cast hcG.ne'
  have hcT0 : (cT : ℂ) ≠ 0 := by exact_mod_cast hcT.ne'
  have hcG'0 : (cG' : ℂ) ≠ 0 := by exact_mod_cast hcG'.ne'
  have hcT'0 : (cT' : ℂ) ≠ 0 := by exact_mod_cast hcT'.ne'

  have hprod : ∏ v ∈ T, Iv' v = ∏ v ∈ T, Iv v := Finset.prod_congr rfl fun v hv => hIv v hv
  have hprod_erase : ∀ v ∈ T, ∏ u ∈ T.erase v, Iv' u = ∏ u ∈ T.erase v, Iv u := fun v _ =>
    Finset.prod_congr rfl fun u hu => hIv u (Finset.mem_of_mem_erase hu)
  have hsum' : ∑ v ∈ T, Jv' v * ∏ u ∈ T.erase v, Iv' u = ∑ v ∈ T, Jv' v * ∏ u ∈ T.erase v, Iv u :=
    Finset.sum_congr rfl fun v hv => by rw [hprod_erase v hv]

  have hsplit : ∑ v ∈ T, Jv' v * ∏ u ∈ T.erase v, Iv u - ℓ * ∑ v ∈ T, Jv v * ∏ u ∈ T.erase v, Iv u =
      ∑ v ∈ SK, (Jv' v - ℓ * Jv v) * ∏ u ∈ T.erase v, Iv u := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    have h1 : ∑ v ∈ T, (Jv' v * ∏ u ∈ T.erase v, Iv u - ℓ * (Jv v * ∏ u ∈ T.erase v, Iv u)) =
        ∑ v ∈ T, (Jv' v - ℓ * Jv v) * ∏ u ∈ T.erase v, Iv u :=
      Finset.sum_congr rfl fun v _ => by ring
    rw [h1, ← Finset.sum_sdiff hST]
    have h2 : ∑ v ∈ T \ SK, (Jv' v - ℓ * Jv v) * ∏ u ∈ T.erase v, Iv u = 0 := by
      refine Finset.sum_eq_zero fun v hv => ?_
      rw [Finset.mem_sdiff] at hv
      rw [hJv v hv.1 hv.2, hℓ, sub_self, zero_mul]
    rw [h2, zero_add]
  rw [hJ', hJ, hIa, hprod, hsum']
  push_cast
  have key : ∀ (A P S S0 : ℂ), S - ℓ * S0 = ∑ v ∈ SK, (Jv' v - ℓ * Jv v) * ∏ u ∈ T.erase v, Iv u →
      (cG' : ℂ) * (cT' : ℂ)⁻¹ * (Ja' * P + A * S) - ℓ * ((cG' : ℂ) * cT / (cG * cT')) * ((cG : ℂ) * (cT : ℂ)⁻¹ * (Ja * P + A * S0)) =
      (cG' : ℂ) * (cT' : ℂ)⁻¹ * ((Ja' - ℓ * Ja) * P + A * ∑ v ∈ SK, (Jv' v - ℓ * Jv v) * ∏ u ∈ T.erase v, Iv u) := by
    intro A P S S0 h
    rw [← h]
    field_simp
    ring
  exact key Ia (∏ v ∈ T, Iv v) _ _ hsplit

end S_AutomorphicForm_sub_finrank_mul_ratio_mul_eq_mul_window_arch_add_sum_window_of_forall_eq_of_forall_eq_finrank_mul
end P2MW

-- merged from Theorems/Thm_AutomorphicForm_sub_finrank_mul_ratio_mul_eq_mul_window_arch_add_sum_window_of_forall_eq_of_forall_eq_finrank_mul.lean
section
set_option autoImplicit false

open NumberField IsDedekindDomain

theorem AutomorphicForm.sub_finrank_mul_ratio_mul_eq_mul_window_arch_add_sum_window_of_forall_eq_of_forall_eq_finrank_mul
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [DecidableEq (HeightOneSpectrum (𝓞 K))]
    (SK T : Finset (HeightOneSpectrum (𝓞 K))) (hST : SK ⊆ T)

    (cG cT cG' cT' : ℝ) (hcG : 0 < cG) (hcT : 0 < cT) (hcG' : 0 < cG') (hcT' : 0 < cT')

    (Ia' Ja' Ia Ja : ℂ) (Iv' Jv' Iv Jv : HeightOneSpectrum (𝓞 K) → ℂ)

    (J' J : ℂ)
    (hJ' : J' = cG' * cT'⁻¹ * (Ja' * ∏ v ∈ T, Iv' v + Ia' * ∑ v ∈ T, Jv' v * ∏ u ∈ T.erase v, Iv' u))
    (hJ : J = cG * cT⁻¹ * (Ja * ∏ v ∈ T, Iv v + Ia * ∑ v ∈ T, Jv v * ∏ u ∈ T.erase v, Iv u))

    (hIa : Ia' = Ia) (hIv : ∀ v ∈ T, Iv' v = Iv v)
    (hJv : ∀ v ∈ T, v ∉ SK → Jv' v = (Module.finrank K L : ℂ) * Jv v) :
    J' - (Module.finrank K L : ℂ) * (((cG' * cT) / (cG * cT') : ℝ) : ℂ) * J =
      ((cG' * cT'⁻¹ : ℝ) : ℂ) *
        ((Ja' - (Module.finrank K L : ℂ) * Ja) * ∏ v ∈ T, Iv v +
          Ia * ∑ v ∈ SK, (Jv' v - (Module.finrank K L : ℂ) * Jv v) * ∏ u ∈ T.erase v, Iv u) := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_sub_finrank_mul_ratio_mul_eq_mul_window_arch_add_sum_window_of_forall_eq_of_forall_eq_finrank_mul.solution

end
