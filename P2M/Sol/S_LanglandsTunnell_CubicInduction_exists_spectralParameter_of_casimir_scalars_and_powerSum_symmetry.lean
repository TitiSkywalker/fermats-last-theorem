import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Functor.KanExtension.Adjunction
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_spectralParameter_of_casimir_scalars_and_powerSum_symmetry

set_option autoImplicit false

open Polynomial

theorem solution
    (lam₁ lam₂ lam₃ : ℂ) :
    (∃ ν : Fin 3 → ℂ,
      lam₁ = ∑ a, ν a ∧
      lam₂ = (∑ a, ν a ^ 2) - 2 ∧
      lam₃ = (∑ a, ν a ^ 3) + (∑ a, ν a ^ 2) - (ν 0 * ν 1 + ν 0 * ν 2 + ν 1 * ν 2) - 2 * (∑ a, ν a) - 3) ∧
    ∀ ν : Fin 3 → ℂ,
      lam₁ = ∑ a, ν a →
      lam₂ = (∑ a, ν a ^ 2) - 2 →
      lam₃ = (∑ a, ν a ^ 3) + (∑ a, ν a ^ 2) - (ν 0 * ν 1 + ν 0 * ν 2 + ν 1 * ν 2) - 2 * (∑ a, ν a) - 3 →
      lam₁.re = 0 → lam₂.im = 0 → lam₃ + (starRingEnd ℂ) (lam₃ + lam₁ ^ 2 - 3 * lam₂) = 0 →
      (∑ a, ν a).re = 0 ∧ (∑ a, ν a ^ 2).im = 0 ∧ (∑ a, ν a ^ 3).re = 0 := by
  classical
  refine ⟨?_, ?_⟩
  ·
    set e₁ : ℂ := lam₁ with he₁
    set q : ℂ := lam₂ + 2 with hq
    set e₂ : ℂ := (e₁ ^ 2 - q) / 2 with he₂
    set p₃ : ℂ := lam₃ - q + e₂ + 2 * e₁ + 3 with hp₃
    set e₃ : ℂ := (p₃ - e₁ ^ 3 + 3 * e₁ * e₂) / 3 with he₃
    let f : ℂ[X] := X ^ 3 - C e₁ * X ^ 2 + C e₂ * X - C e₃
    have hfm : f.Monic := by
      show (X ^ 3 - C e₁ * X ^ 2 + C e₂ * X - C e₃ : ℂ[X]).Monic
      monicity!
    have hfd : f.natDegree = 3 := by
      show (X ^ 3 - C e₁ * X ^ 2 + C e₂ * X - C e₃ : ℂ[X]).natDegree = 3
      compute_degree!
    have hsplit : f.Splits := IsAlgClosed.splits f
    have hcard : f.roots.card = 3 := by rw [← hsplit.natDegree_eq_card_roots, hfd]
    obtain ⟨x, y, z, hxyz⟩ := Multiset.card_eq_three.mp hcard
    have hprod : f = (X - C x) * (X - C y) * (X - C z) := by
      rw [hsplit.eq_prod_roots_of_monic hfm, hxyz]
      simp [mul_assoc]
    set s₁ : ℂ := x + y + z with hs₁
    set s₂ : ℂ := x * y + x * z + y * z with hs₂
    set s₃ : ℂ := x * y * z with hs₃
    have hexp : (X - C x) * (X - C y) * (X - C z) = (X ^ 3 - C s₁ * X ^ 2 + C s₂ * X - C s₃ : ℂ[X]) := by
      rw [hs₁, hs₂, hs₃]; simp only [map_add, map_mul]; ring
    have hf2 : f.coeff 2 = -e₁ := by simp [f, coeff_X_pow, coeff_C_mul]
    have hf1 : f.coeff 1 = e₂ := by simp [f, coeff_X_pow, coeff_C_mul]
    have hf0 : f.coeff 0 = -e₃ := by simp [f, coeff_X_pow, coeff_C_mul]
    have hg2 : (X ^ 3 - C s₁ * X ^ 2 + C s₂ * X - C s₃ : ℂ[X]).coeff 2 = -s₁ := by simp [coeff_X_pow, coeff_C_mul]
    have hg1 : (X ^ 3 - C s₁ * X ^ 2 + C s₂ * X - C s₃ : ℂ[X]).coeff 1 = s₂ := by simp [coeff_X_pow, coeff_C_mul]
    have hg0 : (X ^ 3 - C s₁ * X ^ 2 + C s₂ * X - C s₃ : ℂ[X]).coeff 0 = -s₃ := by simp [coeff_X_pow, coeff_C_mul]
    have hfg := hprod.trans hexp
    have hv1 : s₁ = e₁ := by
      have h := congrArg (fun g : ℂ[X] => g.coeff 2) hfg
      simp only [hf2, hg2] at h; linear_combination h
    have hv2 : s₂ = e₂ := by
      have h := congrArg (fun g : ℂ[X] => g.coeff 1) hfg
      simp only [hf1, hg1] at h; exact h.symm
    have hv3 : s₃ = e₃ := by
      have h := congrArg (fun g : ℂ[X] => g.coeff 0) hfg
      simp only [hf0, hg0] at h; linear_combination h
    have hs2 : x ^ 2 + y ^ 2 + z ^ 2 = q := by
      have : x ^ 2 + y ^ 2 + z ^ 2 = s₁ ^ 2 - 2 * s₂ := by rw [hs₁, hs₂]; ring
      rw [this, hv1, hv2, he₂]; ring
    have hs3 : x ^ 3 + y ^ 3 + z ^ 3 = p₃ := by
      have : x ^ 3 + y ^ 3 + z ^ 3 = s₁ ^ 3 - 3 * s₁ * s₂ + 3 * s₃ := by rw [hs₁, hs₂, hs₃]; ring
      rw [this, hv1, hv2, hv3, he₃]; ring
    have hsum1 : (∑ a : Fin 3, (![x, y, z] : Fin 3 → ℂ) a) = x + y + z := by
      simp [Fin.sum_univ_three, add_assoc]
    have hsum2 : (∑ a : Fin 3, (![x, y, z] : Fin 3 → ℂ) a ^ 2) = x ^ 2 + y ^ 2 + z ^ 2 := by
      simp [Fin.sum_univ_three, add_assoc]
    have hsum3 : (∑ a : Fin 3, (![x, y, z] : Fin 3 → ℂ) a ^ 3) = x ^ 3 + y ^ 3 + z ^ 3 := by
      simp [Fin.sum_univ_three, add_assoc]
    have hee : ((![x, y, z] : Fin 3 → ℂ) 0 * (![x, y, z] : Fin 3 → ℂ) 1 + (![x, y, z] : Fin 3 → ℂ) 0 * (![x, y, z] : Fin 3 → ℂ) 2 +
        (![x, y, z] : Fin 3 → ℂ) 1 * (![x, y, z] : Fin 3 → ℂ) 2) = s₂ := by
      rw [hs₂]; simp
    refine ⟨![x, y, z], ?_, ?_, ?_⟩
    · rw [hsum1, ← hs₁, hv1]
    · rw [hsum2, hs2, hq]; ring
    · rw [hsum3, hsum2, hee, hsum1, ← hs₁, hs3, hs2, hv2, hv1, hp₃]; ring
  ·
    intro ν h1 h2 h3 hre him hC
    subst lam₁ lam₂ lam₃
    refine ⟨hre, by simpa using him, ?_⟩

    have hN : (∑ a, ν a) ^ 2 = (∑ a, ν a ^ 2) + 2 * (ν 0 * ν 1 + ν 0 * ν 2 + ν 1 * ν 2) := by
      simp only [Fin.sum_univ_three]; ring
    have hCre := congrArg Complex.re hC
    have hNre := congrArg Complex.re hN
    simp only [map_add, map_sub, Complex.add_re, Complex.sub_re, Complex.conj_re, Complex.zero_re] at hCre
    simp only [Complex.add_re] at hNre

    have h2re : ((2 : ℂ) * (∑ a, ν a)).re = 2 * (∑ a, ν a).re := by simp
    have h3re : ((3 : ℂ) * (∑ a, ν a ^ 2 - 2)).re = 3 * ((∑ a, ν a ^ 2).re - 2) := by simp [Complex.sub_re]
    have h2e : ((2 : ℂ) * (ν 0 * ν 1 + ν 0 * ν 2 + ν 1 * ν 2)).re = 2 * (ν 0 * ν 1 + ν 0 * ν 2 + ν 1 * ν 2).re := by simp
    have h3' : ((3 : ℂ)).re = 3 := by simp
    rw [h2e] at hNre
    simp only [Complex.add_re] at hNre
    linarith [hCre, hNre, hre, h2re, h3re, h3']

end S_LanglandsTunnell_CubicInduction_exists_spectralParameter_of_casimir_scalars_and_powerSum_symmetry
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_exists_spectralParameter_of_casimir_scalars_and_powerSum_symmetry.lean
section
set_option autoImplicit false

theorem
LanglandsTunnell.CubicInduction.exists_spectralParameter_of_casimir_scalars_and_powerSum_symmetry
    (lam₁ lam₂ lam₃ : ℂ) :
    (∃ ν : Fin 3 → ℂ,
      lam₁ = ∑ a, ν a ∧
      lam₂ = (∑ a, ν a ^ 2) - 2 ∧
      lam₃ = (∑ a, ν a ^ 3) + (∑ a, ν a ^ 2) - (ν 0 * ν 1 + ν 0 * ν 2 + ν 1 * ν 2) - 2 * (∑ a, ν a) - 3) ∧
    ∀ ν : Fin 3 → ℂ,
      lam₁ = ∑ a, ν a →
      lam₂ = (∑ a, ν a ^ 2) - 2 →
      lam₃ = (∑ a, ν a ^ 3) + (∑ a, ν a ^ 2) - (ν 0 * ν 1 + ν 0 * ν 2 + ν 1 * ν 2) - 2 * (∑ a, ν a) - 3 →
      lam₁.re = 0 → lam₂.im = 0 → lam₃ + (starRingEnd ℂ) (lam₃ + lam₁ ^ 2 - 3 * lam₂) = 0 →
      (∑ a, ν a).re = 0 ∧ (∑ a, ν a ^ 2).im = 0 ∧ (∑ a, ν a ^ 3).re = 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_exists_spectralParameter_of_casimir_scalars_and_powerSum_symmetry.solution

end
