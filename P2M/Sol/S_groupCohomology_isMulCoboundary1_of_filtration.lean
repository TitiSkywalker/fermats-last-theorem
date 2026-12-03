import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_isMulCoboundary1_of_filtration

set_option autoImplicit false
open groupCohomology

set_option maxHeartbeats 1600000 in
theorem solution
    {G M : Type*} [Group G] [CommGroup M] [MulDistribMulAction G M]
    (F : ℕ → Subgroup M) (hF0 : F 0 = ⊤)
    (hstab : ∀ (n : ℕ) (g : G) (x : M), x ∈ F n → g • x ∈ F n)
    (hcomplete : ∀ s : ℕ → M, (∀ n, s (n + 1) / s n ∈ F n) → ∃ x : M, ∀ n, x / s n ∈ F n)
    (hsep : ∀ x : M, (∀ n, x ∈ F n) → x = 1)
    (hgr : ∀ (n : ℕ) (f : G → M), (∀ g, f g ∈ F n) → IsMulCocycle₁ f →
      ∃ a ∈ F n, ∀ g, f g / (g • a / a) ∈ F (n + 1))
    (f : G → M) (hf : IsMulCocycle₁ f) : IsMulCoboundary₁ f := by

  have step : ∀ (n : ℕ) (b : M), (∀ g, f g / (g • b / b) ∈ F n) →
      ∃ a ∈ F n, ∀ g, f g / (g • (b * a) / (b * a)) ∈ F (n + 1) := by
    intro n b hb
    have hcoc : IsMulCocycle₁ (fun g => f g / (g • b / b)) := by
      intro g h
      simp only [hf g h, mul_smul, smul_div']
      apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div]; abel
    obtain ⟨a, haF, ha⟩ := hgr n _ hb hcoc
    refine ⟨a, haF, fun g => ?_⟩
    have e : f g / (g • (b * a) / (b * a)) = f g / (g • b / b) / (g • a / a) := by
      simp only [smul_mul']
      apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div]; abel
    rw [e]
    exact ha g
  choose! step hstepF hstepP using step

  obtain ⟨b, hb0, hbs⟩ : ∃ b : ℕ → M, b 0 = 1 ∧ ∀ n, b (n + 1) = b n * step n (b n) :=
    ⟨fun n => Nat.rec 1 (fun k bk => bk * step k bk) n, rfl, fun n => rfl⟩
  have hbP : ∀ n g, f g / (g • b n / b n) ∈ F n := by
    intro n
    induction n with
    | zero => intro g; rw [hF0]; exact Subgroup.mem_top _
    | succ n ih => intro g; rw [hbs]; exact hstepP n (b n) ih g
  have hbC : ∀ n, b (n + 1) / b n ∈ F n := by
    intro n
    have e : b (n + 1) / b n = step n (b n) := by
      rw [hbs]
      apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div]; abel
    rw [e]
    exact hstepF n (b n) (hbP n)
  obtain ⟨x, hx⟩ := hcomplete b hbC
  refine ⟨x, fun g => ?_⟩
  have hmem : ∀ n, f g / (g • x / x) ∈ F n := by
    intro n
    have e : f g / (g • x / x) = f g / (g • b n / b n) / (g • (x / b n) / (x / b n)) := by
      simp only [smul_div']
      apply Additive.ofMul.injective; simp only [ofMul_div]; abel
    rw [e]
    exact (F n).div_mem (hbP n g) ((F n).div_mem (hstab n g _ (hx n)) (hx n))
  have h1 := hsep _ hmem
  rw [div_eq_one] at h1
  exact h1.symm

end S_groupCohomology_isMulCoboundary1_of_filtration
end P2MW

-- merged from Theorems/Thm_groupCohomology_isMulCoboundary1_of_filtration.lean
section
set_option autoImplicit false
open groupCohomology
theorem groupCohomology.isMulCoboundary1_of_filtration
    {G M : Type*} [Group G] [CommGroup M] [MulDistribMulAction G M]
    (F : ℕ → Subgroup M) (hF0 : F 0 = ⊤)
    (hstab : ∀ (n : ℕ) (g : G) (x : M), x ∈ F n → g • x ∈ F n)
    (hcomplete : ∀ s : ℕ → M, (∀ n, s (n + 1) / s n ∈ F n) → ∃ x : M, ∀ n, x / s n ∈ F n)
    (hsep : ∀ x : M, (∀ n, x ∈ F n) → x = 1)
    (hgr : ∀ (n : ℕ) (f : G → M), (∀ g, f g ∈ F n) → IsMulCocycle₁ f →
      ∃ a ∈ F n, ∀ g, f g / (g • a / a) ∈ F (n + 1))
    (f : G → M) (hf : IsMulCocycle₁ f) : IsMulCoboundary₁ f := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_isMulCoboundary1_of_filtration.solution

end
