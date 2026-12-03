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

namespace P2MW.S_groupCohomology_isMulCoboundary2_of_filtration

set_option autoImplicit false
open groupCohomology

set_option maxHeartbeats 1600000 in
theorem solution
    {G M : Type*} [Group G] [CommGroup M] [MulDistribMulAction G M]
    (F : ℕ → Subgroup M) (hF0 : F 0 = ⊤)
    (hstab : ∀ (n : ℕ) (g : G) (x : M), x ∈ F n → g • x ∈ F n)
    (hcomplete : ∀ s : ℕ → M, (∀ n, s (n + 1) / s n ∈ F n) → ∃ x : M, ∀ n, x / s n ∈ F n)
    (hsep : ∀ x : M, (∀ n, x ∈ F n) → x = 1)
    (hgr : ∀ (n : ℕ) (f : G × G → M), (∀ x, f x ∈ F n) → IsMulCocycle₂ f →
      ∃ c : G → M, (∀ g, c g ∈ F n) ∧ ∀ g h, f (g, h) / (g • c h / c (g * h) * c g) ∈ F (n + 1))
    (f : G × G → M) (hf : IsMulCocycle₂ f) : IsMulCoboundary₂ f := by

  have step : ∀ (n : ℕ) (B : G → M), (∀ g h, f (g, h) / (g • B h / B (g * h) * B g) ∈ F n) →
      ∃ c : G → M, (∀ g, c g ∈ F n) ∧
        ∀ g h, f (g, h) / (g • (B h * c h) / (B (g * h) * c (g * h)) * (B g * c g)) ∈ F (n + 1) := by
    intro n B hB
    have hcoc : IsMulCocycle₂ (fun x => f x / (x.1 • B x.2 / B (x.1 * x.2) * B x.1)) := by
      intro g h j
      dsimp only
      rw [div_mul_div_comm, hf g h j]
      simp only [mul_smul, smul_div', smul_mul', mul_assoc]
      apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div]; abel
    obtain ⟨c, hcF, hc⟩ := hgr n _ (fun x => hB x.1 x.2) hcoc
    refine ⟨c, hcF, fun g h => ?_⟩
    have e : f (g, h) / (g • (B h * c h) / (B (g * h) * c (g * h)) * (B g * c g))
        = f (g, h) / (g • B h / B (g * h) * B g) / (g • c h / c (g * h) * c g) := by
      simp only [smul_mul']
      apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div]; abel
    rw [e]
    exact hc g h
  choose! step hstepF hstepP using step

  obtain ⟨B, hB0, hBs⟩ : ∃ B : ℕ → G → M, B 0 = 1 ∧ ∀ n, B (n + 1) = B n * step n (B n) :=
    ⟨fun n => Nat.rec 1 (fun k Bk => Bk * step k Bk) n, rfl, fun n => rfl⟩
  have hBP : ∀ n g h, f (g, h) / (g • B n h / B n (g * h) * B n g) ∈ F n := by
    intro n
    induction n with
    | zero => intro g h; rw [hF0]; exact Subgroup.mem_top _
    | succ n ih =>
      intro g h
      rw [hBs]
      simp only [Pi.mul_apply]
      exact hstepP n (B n) ih g h
  have hBC : ∀ g n, B (n + 1) g / B n g ∈ F n := by
    intro g n
    have e : B (n + 1) g / B n g = step n (B n) g := by
      rw [hBs, Pi.mul_apply]
      apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div]; abel
    rw [e]
    exact hstepF n (B n) (hBP n) g
  choose x hx using fun g => hcomplete (fun n => B n g) (hBC g)
  refine ⟨x, fun g h => ?_⟩
  have hmem : ∀ n, f (g, h) / (g • x h / x (g * h) * x g) ∈ F n := by
    intro n
    have e : f (g, h) / (g • x h / x (g * h) * x g)
        = f (g, h) / (g • B n h / B n (g * h) * B n g)
          / (g • (x h / B n h) / (x (g * h) / B n (g * h)) * (x g / B n g)) := by
      simp only [smul_div']
      apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_div]; abel
    rw [e]
    exact (F n).div_mem (hBP n g h)
      ((F n).mul_mem ((F n).div_mem (hstab n g _ (hx h n)) (hx _ n)) (hx g n))
  have h1 := hsep _ hmem
  rw [div_eq_one] at h1
  exact h1.symm

end S_groupCohomology_isMulCoboundary2_of_filtration
end P2MW

-- merged from Theorems/Thm_groupCohomology_isMulCoboundary2_of_filtration.lean
section
set_option autoImplicit false
open groupCohomology
theorem groupCohomology.isMulCoboundary2_of_filtration
    {G M : Type*} [Group G] [CommGroup M] [MulDistribMulAction G M]
    (F : ℕ → Subgroup M) (hF0 : F 0 = ⊤)
    (hstab : ∀ (n : ℕ) (g : G) (x : M), x ∈ F n → g • x ∈ F n)
    (hcomplete : ∀ s : ℕ → M, (∀ n, s (n + 1) / s n ∈ F n) → ∃ x : M, ∀ n, x / s n ∈ F n)
    (hsep : ∀ x : M, (∀ n, x ∈ F n) → x = 1)
    (hgr : ∀ (n : ℕ) (f : G × G → M), (∀ x, f x ∈ F n) → IsMulCocycle₂ f →
      ∃ c : G → M, (∀ g, c g ∈ F n) ∧ ∀ g h, f (g, h) / (g • c h / c (g * h) * c g) ∈ F (n + 1))
    (f : G × G → M) (hf : IsMulCocycle₂ f) : IsMulCoboundary₂ f := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_isMulCoboundary2_of_filtration.solution

end
