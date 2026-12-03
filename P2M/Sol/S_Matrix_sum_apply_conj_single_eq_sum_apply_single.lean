import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Matrix_sum_apply_conj_single_eq_sum_apply_single

set_option autoImplicit false

namespace AdInvAsm

variable {K : Type} [Field K]

abbrev s (i j : Fin 3) : Matrix (Fin 3) (Fin 3) K := Matrix.single i j (1 : K)

theorem single_mul_eq (D : Matrix (Fin 3) (Fin 3) K) (i j : Fin 3) :
    s i j * D = ∑ b : Fin 3, D j b • (s i b : Matrix (Fin 3) (Fin 3) K) := by
  ext x y
  simp only [s, Matrix.mul_apply, Matrix.single_apply, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    ite_mul, one_mul, zero_mul, mul_ite, mul_one, mul_zero]
  by_cases hx : i = x
  · subst hx
    rw [Finset.sum_eq_single j (fun n _ hn => if_neg (fun h => hn h.2.symm)) (fun h => absurd (Finset.mem_univ j) h),
      if_pos ⟨rfl, rfl⟩]
    rw [Finset.sum_eq_single y (fun b _ hb => if_neg (fun h => hb h.2)) (fun h => absurd (Finset.mem_univ y) h),
      if_pos ⟨rfl, rfl⟩]
  · rw [Finset.sum_eq_zero (fun n _ => if_neg (fun h => hx h.1)), Finset.sum_eq_zero (fun b _ => if_neg (fun h => hx h.1))]

theorem mul_single_eq (C : Matrix (Fin 3) (Fin 3) K) (j k : Fin 3) :
    C * s j k = ∑ c : Fin 3, C c j • (s c k : Matrix (Fin 3) (Fin 3) K) := by
  ext x y
  simp only [s, Matrix.mul_apply, Matrix.single_apply, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    mul_ite, mul_one, mul_zero]
  by_cases hy : k = y
  · subst hy
    rw [Finset.sum_eq_single j (fun n _ hn => if_neg (fun h => hn h.1.symm)) (fun h => absurd (Finset.mem_univ j) h),
      if_pos ⟨rfl, rfl⟩]
    rw [Finset.sum_eq_single x (fun c _ hc => if_neg (fun h => hc h.1)) (fun h => absurd (Finset.mem_univ x) h),
      if_pos ⟨rfl, rfl⟩]
  · rw [Finset.sum_eq_zero (fun n _ => if_neg (fun h => hy h.2)), Finset.sum_eq_zero (fun c _ => if_neg (fun h => hy h.2))]

theorem contractCD (C : Matrix (Fin 3) (Fin 3) K) (hC : C.det ≠ 0) (c b : Fin 3) :
    (∑ j : Fin 3, C c j * C⁻¹ j b) = if c = b then 1 else 0 := by
  have h : C * C⁻¹ = 1 := Matrix.mul_nonsing_inv C (isUnit_iff_ne_zero.2 hC)
  have := congrFun (congrFun h c) b
  rw [Matrix.mul_apply, Matrix.one_apply] at this
  exact this

variable {W : Type} [AddCommGroup W] [Module K W]

theorem stageA (C : Matrix (Fin 3) (Fin 3) K) (hC : C.det ≠ 0) (γ : Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] W)
    (X Y : Matrix (Fin 3) (Fin 3) K) (i k : Fin 3) :
    (∑ j : Fin 3, γ (X * s i j * C⁻¹) (C * s j k * Y)) = ∑ b : Fin 3, γ (X * s i b) (s b k * Y) := by
  have h1 : ∀ j, X * s i j * C⁻¹ = ∑ b : Fin 3, C⁻¹ j b • (X * s i b) := fun j => by
    rw [Matrix.mul_assoc, single_mul_eq, Matrix.mul_sum]
    simp only [Matrix.mul_smul]
  have h2 : ∀ j, C * s j k * Y = ∑ c : Fin 3, C c j • (s c k * Y) := fun j => by
    rw [mul_single_eq, Matrix.sum_mul]
    simp only [Matrix.smul_mul]
  simp only [h1, h2, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]

  simp only [Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_comm]
  rw [show (∑ y : Fin 3, ∑ x : Fin 3, (C b x * C⁻¹ x y) • γ (X * s i y) (s b k * Y))
      = ∑ y : Fin 3, (if b = y then (1 : K) else 0) • γ (X * s i y) (s b k * Y) from
    Finset.sum_congr rfl fun y _ => by rw [← Finset.sum_smul, contractCD C hC b y]]
  simp only [ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.mem_univ, if_true]

theorem stageB (C : Matrix (Fin 3) (Fin 3) K) (hC : C.det ≠ 0) (γ : Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] W)
    (b c : Fin 3) :
    (∑ i : Fin 3, γ (C * s i b) (s c i * C⁻¹)) = ∑ a : Fin 3, γ (s a b) (s c a) := by
  simp only [mul_single_eq, single_mul_eq, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
    Finset.smul_sum, smul_smul]

  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  rw [show (∑ y : Fin 3, ∑ x : Fin 3, (C⁻¹ x a * C y x) • γ (s y b) (s c a))
      = ∑ y : Fin 3, (if y = a then (1 : K) else 0) • γ (s y b) (s c a) from
    Finset.sum_congr rfl fun y _ => by
      rw [← Finset.sum_smul, ← contractCD C hC y a]
      exact congrArg (· • _) (Finset.sum_congr rfl fun x _ => mul_comm _ _)]
  simp only [ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

end AdInvAsm

open AdInvAsm in
theorem solution
    {K : Type} [Field K] {V : Type} [AddCommGroup V] [Module K V]
    (C : Matrix (Fin 3) (Fin 3) K) (hC : C.det ≠ 0)
    (β : Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] V)
    (τ : Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] V) :
    (∑ i : Fin 3, ∑ j : Fin 3, β (C * Matrix.single i j 1 * C⁻¹) (C * Matrix.single j i 1 * C⁻¹)
      = ∑ i : Fin 3, ∑ j : Fin 3, β (Matrix.single i j 1) (Matrix.single j i 1)) ∧
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        τ (C * Matrix.single i j 1 * C⁻¹) (C * Matrix.single j k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹)
      = ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        τ (Matrix.single i j 1) (Matrix.single j k 1) (Matrix.single k i 1)) := by
  refine ⟨?_, ?_⟩
  ·
    have hA := fun i => AdInvAsm.stageA C hC β C C⁻¹ i i
    simp only [hA]
    rw [Finset.sum_comm]
    have hB := fun b => AdInvAsm.stageB C hC β b b
    simp only [hB]
    rw [Finset.sum_comm]
  ·
    have hA := fun i k => AdInvAsm.stageA C hC τ C C⁻¹ i k
    have step1 : ∀ i k : Fin 3, (∑ j : Fin 3, τ (C * Matrix.single i j 1 * C⁻¹) (C * Matrix.single j k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹))
        = ∑ b : Fin 3, τ (C * Matrix.single i b 1) (Matrix.single b k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹) := by
      intro i k
      rw [← LinearMap.sum_apply, hA i k, LinearMap.sum_apply]
    rw [show (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
          τ (C * Matrix.single i j 1 * C⁻¹) (C * Matrix.single j k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹))
        = ∑ i : Fin 3, ∑ k : Fin 3, ∑ j : Fin 3,
          τ (C * Matrix.single i j 1 * C⁻¹) (C * Matrix.single j k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹) from
      Finset.sum_congr rfl fun i _ => Finset.sum_comm]
    simp only [step1]

    have step2 : ∀ i b : Fin 3, (∑ k : Fin 3, τ (C * Matrix.single i b 1) (Matrix.single b k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹))
        = ∑ c : Fin 3, τ (C * Matrix.single i b 1) (Matrix.single b c 1) (Matrix.single c i 1 * C⁻¹) := by
      intro i b
      have := AdInvAsm.stageA C hC (τ (C * Matrix.single i b 1)) 1 C⁻¹ b i
      simp only [Matrix.one_mul] at this
      exact this
    rw [show (∑ i : Fin 3, ∑ k : Fin 3, ∑ b : Fin 3, τ (C * Matrix.single i b 1) (Matrix.single b k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹))
        = ∑ i : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3, τ (C * Matrix.single i b 1) (Matrix.single b c 1) (Matrix.single c i 1 * C⁻¹) from
      Finset.sum_congr rfl fun i _ => by rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun b _ => step2 i b]

    have step3 : ∀ b c : Fin 3, (∑ i : Fin 3, τ (C * Matrix.single i b 1) (Matrix.single b c 1) (Matrix.single c i 1 * C⁻¹))
        = ∑ a : Fin 3, τ (Matrix.single a b 1) (Matrix.single b c 1) (Matrix.single c a 1) := by
      intro b c
      have := AdInvAsm.stageB C hC (τ.flip (Matrix.single b c (1 : K))) b c
      simp only [LinearMap.flip_apply] at this
      exact this
    rw [show (∑ i : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3, τ (C * Matrix.single i b 1) (Matrix.single b c 1) (Matrix.single c i 1 * C⁻¹))
        = ∑ b : Fin 3, ∑ c : Fin 3, ∑ a : Fin 3, τ (Matrix.single a b 1) (Matrix.single b c 1) (Matrix.single c a 1) from by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun c _ => step3 b c]
    rw [show (∑ b : Fin 3, ∑ c : Fin 3, ∑ a : Fin 3, τ (Matrix.single a b 1) (Matrix.single b c 1) (Matrix.single c a 1))
        = ∑ b : Fin 3, ∑ a : Fin 3, ∑ c : Fin 3, τ (Matrix.single a b 1) (Matrix.single b c 1) (Matrix.single c a 1) from
      Finset.sum_congr rfl fun b _ => Finset.sum_comm]
    rw [Finset.sum_comm]

end S_Matrix_sum_apply_conj_single_eq_sum_apply_single
end P2MW

-- merged from Theorems/Thm_Matrix_sum_apply_conj_single_eq_sum_apply_single.lean
section
set_option autoImplicit false

theorem Matrix.sum_apply_conj_single_eq_sum_apply_single
    {K : Type} [Field K] {V : Type} [AddCommGroup V] [Module K V]
    (C : Matrix (Fin 3) (Fin 3) K) (hC : C.det ≠ 0)
    (β : Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] V)
    (τ : Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] Matrix (Fin 3) (Fin 3) K →ₗ[K] V) :
    (∑ i : Fin 3, ∑ j : Fin 3, β (C * Matrix.single i j 1 * C⁻¹) (C * Matrix.single j i 1 * C⁻¹)
      = ∑ i : Fin 3, ∑ j : Fin 3, β (Matrix.single i j 1) (Matrix.single j i 1)) ∧
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        τ (C * Matrix.single i j 1 * C⁻¹) (C * Matrix.single j k 1 * C⁻¹) (C * Matrix.single k i 1 * C⁻¹)
      = ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
        τ (Matrix.single i j 1) (Matrix.single j k 1) (Matrix.single k i 1)) := by p2m_exact_reverting @_root_.P2MW.S_Matrix_sum_apply_conj_single_eq_sum_apply_single.solution

end
