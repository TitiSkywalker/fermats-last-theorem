import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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

namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_eq_neg_half_add_mul_I_of_powerSum_symmetry_of_re_eq_neg_half

set_option autoImplicit false

open Complex

namespace ShapeBody

theorem conj_eq_neg_of_re_eq_zero {z : ℂ} (h : z.re = 0) : (starRingEnd ℂ) z = -z := by
  apply Complex.ext <;> simp [h]

theorem conj_eq_self_of_im_eq_zero {z : ℂ} (h : z.im = 0) : (starRingEnd ℂ) z = z := by
  apply Complex.ext <;> simp [h]

theorem core (ν : Fin 3 → ℂ)
    (h1 : (∑ a, ν a).re = 0) (h2 : (∑ a, ν a ^ 2).im = 0) (h3 : (∑ a, ν a ^ 3).re = 0)
    (h0 : (ν 0).re = -1 / 2) :
    ∃ σ σ₃ : ℝ, ν 0 = -1 / 2 + σ * I ∧
      ((ν 1 = 1 / 2 + σ * I ∧ ν 2 = σ₃ * I) ∨ (ν 2 = 1 / 2 + σ * I ∧ ν 1 = σ₃ * I)) := by
  simp only [Fin.sum_univ_three] at h1 h2 h3
  set x := ν 0 with hx
  set y := ν 1 with hy
  set w := ν 2 with hw

  set e₁ := x + y + w with he₁
  set e₂ := x * y + x * w + y * w with he₂
  set e₃ := x * y * w with he₃
  have hp1 : e₁.re = 0 := h1

  have hc1 : (starRingEnd ℂ) e₁ = -e₁ := conj_eq_neg_of_re_eq_zero hp1

  have h2e : 2 * e₂ = e₁ ^ 2 - (x ^ 2 + y ^ 2 + w ^ 2) := by simp only [he₁, he₂]; ring
  have he1sq_im : (e₁ ^ 2).im = 0 := by
    rw [pow_two, Complex.mul_im, hp1]; ring
  have hp2 : e₂.im = 0 := by
    have : (2 * e₂).im = 0 := by rw [h2e, Complex.sub_im, he1sq_im, h2]; ring
    simpa using this
  have hc2 : (starRingEnd ℂ) e₂ = e₂ := conj_eq_self_of_im_eq_zero hp2

  have h3e : 3 * e₃ = (x ^ 3 + y ^ 3 + w ^ 3) - e₁ ^ 3 + 3 * (e₁ * e₂) := by simp only [he₁, he₂, he₃]; ring
  have he1cube_re : (e₁ ^ 3).re = 0 := by
    have : e₁ ^ 3 = e₁ * (e₁ * e₁) := by ring
    rw [this, Complex.mul_re, Complex.mul_re, Complex.mul_im, hp1]; ring
  have he1e2_re : (e₁ * e₂).re = 0 := by rw [Complex.mul_re, hp1, hp2]; ring
  have hp3 : e₃.re = 0 := by
    have : (3 * e₃).re = 0 := by
      rw [h3e, Complex.add_re, Complex.sub_re, h3, he1cube_re]
      rw [show ((3 : ℂ) * (e₁ * e₂)).re = 3 * (e₁ * e₂).re by simp [Complex.mul_re]]
      rw [he1e2_re]; ring
    have : (3 : ℝ) * e₃.re = 0 := by simpa [Complex.mul_re] using this
    linarith
  have hc3 : (starRingEnd ℂ) e₃ = -e₃ := conj_eq_neg_of_re_eq_zero hp3

  let f : ℂ → ℂ := fun t => (t - x) * (t - y) * (t - w)
  have hf : ∀ t, f t = t ^ 3 - e₁ * t ^ 2 + e₂ * t - e₃ := by intro t; simp only [f, he₁, he₂, he₃]; ring
  have key : ∀ z, f (-(starRingEnd ℂ) z) = -(starRingEnd ℂ) (f z) := by
    intro z
    rw [hf, hf, map_sub, map_add, map_sub, map_pow, map_mul, map_mul, map_pow, hc1, hc2, hc3]
    ring

  set σ := x.im with hσ
  have hxeq : x = -1 / 2 + σ * I := by
    apply Complex.ext <;> simp [h0, hσ]
  have hroot : f x = 0 := by simp [f]
  have hroot' : f (-(starRingEnd ℂ) x) = 0 := by rw [key, hroot, map_zero, neg_zero]
  have hconjx : -(starRingEnd ℂ) x = 1 / 2 + σ * I := by
    apply Complex.ext
    · simp only [Complex.neg_re, Complex.conj_re, h0, Complex.add_re, Complex.mul_re, Complex.I_re, Complex.I_im,
        Complex.ofReal_re, Complex.ofReal_im]
      norm_num
    · simp only [Complex.neg_im, Complex.conj_im, hσ, Complex.add_im, Complex.mul_im, Complex.I_re, Complex.I_im,
        Complex.ofReal_re, Complex.ofReal_im, neg_neg]
      norm_num
  rw [hconjx] at hroot'

  have hne : (1 / 2 + σ * I : ℂ) - x ≠ 0 := by
    rw [hxeq]; intro h
    have := congrArg Complex.re h
    norm_num at this
  simp only [f, mul_eq_zero] at hroot'
  rcases hroot' with (h01 | h02) | h03
  · exact absurd h01 hne
  ·
    have hyeq : y = 1 / 2 + σ * I := (sub_eq_zero.mp h02).symm
    have hwre : w.re = 0 := by
      have hyre : y.re = 1 / 2 := by rw [hyeq]; simp
      have := hp1
      simp only [he₁, Complex.add_re, h0, hyre] at this
      linarith
    refine ⟨σ, w.im, hxeq, Or.inl ⟨hyeq, ?_⟩⟩
    apply Complex.ext <;> simp [hwre]
  · have hweq : w = 1 / 2 + σ * I := (sub_eq_zero.mp h03).symm
    have hyre : y.re = 0 := by
      have hwre : w.re = 1 / 2 := by rw [hweq]; simp
      have := hp1
      simp only [he₁, Complex.add_re, h0, hwre] at this
      linarith
    refine ⟨σ, y.im, hxeq, Or.inr ⟨hweq, ?_⟩⟩
    apply Complex.ext <;> simp [hyre]

end ShapeBody

open ShapeBody in
theorem solution
    (ν : Fin 3 → ℂ)
    (h1 : (∑ a, ν a).re = 0) (h2 : (∑ a, ν a ^ 2).im = 0) (h3 : (∑ a, ν a ^ 3).re = 0)
    (a₀ : Fin 3) (ha₀ : (ν a₀).re = -1 / 2) :
    ∃ (σ σ₃ : ℝ) (b c : Fin 3), b ≠ a₀ ∧ c ≠ a₀ ∧ b ≠ c ∧
      ν a₀ = -1 / 2 + σ * Complex.I ∧ ν b = 1 / 2 + σ * Complex.I ∧ ν c = σ₃ * Complex.I := by

  let τ : Equiv.Perm (Fin 3) := Equiv.swap 0 a₀
  let μ : Fin 3 → ℂ := fun a => ν (τ a)
  have hμ0 : μ 0 = ν a₀ := by simp [μ, τ]
  have hs1 : (∑ a, μ a) = ∑ a, ν a := Equiv.sum_comp τ ν
  have hs2 : (∑ a, μ a ^ 2) = ∑ a, ν a ^ 2 := Equiv.sum_comp τ (fun a => ν a ^ 2)
  have hs3 : (∑ a, μ a ^ 3) = ∑ a, ν a ^ 3 := Equiv.sum_comp τ (fun a => ν a ^ 3)
  obtain ⟨σ, σ₃, hμ0', hcases⟩ := core μ (by rw [hs1]; exact h1) (by rw [hs2]; exact h2) (by rw [hs3]; exact h3)
    (by rw [hμ0]; exact ha₀)
  have h10 : τ 1 ≠ a₀ := by
    intro h; have : τ 1 = τ 0 := by rw [h]; simp [τ]
    exact absurd (τ.injective this) (by decide)
  have h20 : τ 2 ≠ a₀ := by
    intro h; have : τ 2 = τ 0 := by rw [h]; simp [τ]
    exact absurd (τ.injective this) (by decide)
  have h12 : τ 1 ≠ τ 2 := fun h => absurd (τ.injective h) (by decide)
  rcases hcases with ⟨hb, hc⟩ | ⟨hb, hc⟩
  · exact ⟨σ, σ₃, τ 1, τ 2, h10, h20, h12, hμ0 ▸ hμ0', hb, hc⟩
  · exact ⟨σ, σ₃, τ 2, τ 1, h20, h10, h12.symm, hμ0 ▸ hμ0', hb, hc⟩

end S_LanglandsTunnell_CubicInduction_exists_eq_neg_half_add_mul_I_of_powerSum_symmetry_of_re_eq_neg_half
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_exists_eq_neg_half_add_mul_I_of_powerSum_symmetry_of_re_eq_neg_half.lean
section
set_option autoImplicit false

theorem
LanglandsTunnell.CubicInduction.exists_eq_neg_half_add_mul_I_of_powerSum_symmetry_of_re_eq_neg_half
    (ν : Fin 3 → ℂ)
    (h1 : (∑ a, ν a).re = 0) (h2 : (∑ a, ν a ^ 2).im = 0) (h3 : (∑ a, ν a ^ 3).re = 0)
    (a₀ : Fin 3) (ha₀ : (ν a₀).re = -1 / 2) :
    ∃ (σ σ₃ : ℝ) (b c : Fin 3), b ≠ a₀ ∧ c ≠ a₀ ∧ b ≠ c ∧
      ν a₀ = -1 / 2 + σ * Complex.I ∧ ν b = 1 / 2 + σ * Complex.I ∧ ν c = σ₃ * Complex.I := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_exists_eq_neg_half_add_mul_I_of_powerSum_symmetry_of_re_eq_neg_half.solution

end
