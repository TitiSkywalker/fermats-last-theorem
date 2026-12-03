import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_nonempty_algEquiv_matrix_of_normForm_eq_zero

set_option autoImplicit false

open scoped Quaternion

namespace QuatSplit

variable {K : Type} [Field K]

theorem exists_sq_sub_of_sq (h2 : (2 : K) ≠ 0) {a : K} (b : K) {c : K} (hc : c ≠ 0) (hca : c ^ 2 = a) :
    ∃ s t : K, s ^ 2 - a * t ^ 2 = b := by
  refine ⟨(b + 1) / 2, (1 - b) / (2 * c), ?_⟩
  rw [← hca]
  field_simp
  ring

theorem exists_sq_sub_of_isotropic (h2 : (2 : K) ≠ 0) {a b : K} (ha : a ≠ 0)
    (x₀ x₁ x₂ x₃ : K) (hx : ¬ (x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0))
    (h0 : x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0) :
    ∃ s t : K, s ^ 2 - a * t ^ 2 = b := by
  by_cases hD : x₂ ^ 2 - a * x₃ ^ 2 = 0
  ·
    by_cases hx₃ : x₃ = 0
    · have hx₂ : x₂ = 0 := by
        rw [hx₃] at hD; simpa using hD
      have hx₁ : x₁ ≠ 0 := by
        intro hx₁
        apply hx
        rw [hx₁, hx₂, hx₃] at h0
        have : x₀ = 0 := by simpa using h0
        exact ⟨this, hx₁, hx₂, hx₃⟩
      have h0' : x₀ ^ 2 = a * x₁ ^ 2 := by
        rw [hx₂, hx₃] at h0; linear_combination h0
      refine exists_sq_sub_of_sq h2 b (c := x₀ / x₁) ?_ ?_
      · intro hc
        rw [div_eq_zero_iff] at hc
        rcases hc with hc | hc
        · rw [hc] at h0'
          have : a * x₁ ^ 2 = 0 := by simpa using h0'.symm
          rcases mul_eq_zero.mp this with h | h
          · exact ha h
          · exact hx₁ (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h)
        · exact hx₁ hc
      · field_simp
        linear_combination h0'
    · refine exists_sq_sub_of_sq h2 b (c := x₂ / x₃) ?_ ?_
      · intro hc
        rw [div_eq_zero_iff] at hc
        rcases hc with hc | hc
        · rw [hc] at hD
          have : a * x₃ ^ 2 = 0 := by simpa using hD
          rcases mul_eq_zero.mp this with h | h
          · exact ha h
          · exact hx₃ (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h)
        · exact hx₃ hc
      · field_simp
        linear_combination hD
  ·
    refine ⟨(x₀ * x₂ - a * x₁ * x₃) / (x₂ ^ 2 - a * x₃ ^ 2), (x₀ * x₃ - x₁ * x₂) / (x₂ ^ 2 - a * x₃ ^ 2), ?_⟩
    field_simp
    linear_combination (x₂ ^ 2 - a * x₃ ^ 2) * h0

def matI (a : K) : Matrix (Fin 2) (Fin 2) K := !![0, a; 1, 0]
def matJ (a s t : K) : Matrix (Fin 2) (Fin 2) K := !![s, -(a * t); t, -s]

def basisM (a b s t : K) (hst : s ^ 2 - a * t ^ 2 = b) :
    QuaternionAlgebra.Basis (Matrix (Fin 2) (Fin 2) K) a 0 b where
  i := matI a
  j := matJ a s t
  k := matI a * matJ a s t
  i_mul_i := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [matI, Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply]
  j_mul_j := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [matJ, Matrix.mul_apply, Fin.sum_univ_two, Matrix.smul_apply, ← hst] <;> ring
  i_mul_j := rfl
  j_mul_i := by
    rw [zero_smul, zero_sub]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [matI, matJ, Matrix.mul_apply, Fin.sum_univ_two, Matrix.neg_apply] <;> ring

theorem lift_apply (a b s t : K) (hst : s ^ 2 - a * t ^ 2 = b) (x : ℍ[K, a, b]) :
    (basisM a b s t hst).lift x =
      !![x.re + x.imJ * s + x.imK * (a * t), x.imI * a - x.imJ * (a * t) - x.imK * (a * s);
         x.imI + x.imJ * t + x.imK * s, x.re - x.imJ * s - x.imK * (a * t)] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [QuaternionAlgebra.Basis.lift, basisM, matI, matJ, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.add_apply, Matrix.smul_apply, Algebra.algebraMap_eq_smul_one] <;> ring

theorem lift_injective (h2 : (2 : K) ≠ 0) (a b s t : K) (ha : a ≠ 0) (hb : b ≠ 0)
    (hst : s ^ 2 - a * t ^ 2 = b) :
    Function.Injective (basisM a b s t hst).liftHom := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  change (basisM a b s t hst).lift x = 0 at hx
  rw [lift_apply] at hx
  have e11 := congrFun (congrFun hx 0) 0
  have e12 := congrFun (congrFun hx 0) 1
  have e21 := congrFun (congrFun hx 1) 0
  have e22 := congrFun (congrFun hx 1) 1
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, Matrix.zero_apply] at e11 e12 e21 e22

  have hre : x.re = 0 := by
    have : (2 : K) * x.re = 0 := by linear_combination e11 + e22
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h h2
    · exact h
  have himI : x.imI = 0 := by
    have : (2 : K) * a * x.imI = 0 := by linear_combination e12 + a * e21
    rcases mul_eq_zero.mp this with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact absurd h h2
      · exact absurd h ha
    · exact h

  have eq1 : x.imJ * s + x.imK * (a * t) = 0 := by linear_combination e11 - hre
  have eq2 : x.imJ * t + x.imK * s = 0 := by linear_combination e21 - himI
  have himJ : x.imJ = 0 := by
    have : x.imJ * b = 0 := by linear_combination s * eq1 - (a * t) * eq2 - x.imJ * hst
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h hb
  have himK : x.imK = 0 := by
    have : x.imK * b = 0 := by
      linear_combination (-(t)) * eq1 + s * eq2 - x.imK * hst + 0 * himJ + (t * s - s * t) * himJ
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h hb
  ext <;> simp [hre, himI, himJ, himK]

noncomputable def algEquivMatrix (h2 : (2 : K) ≠ 0) (a b s t : K) (ha : a ≠ 0) (hb : b ≠ 0)
    (hst : s ^ 2 - a * t ^ 2 = b) : ℍ[K, a, b] ≃ₐ[K] Matrix (Fin 2) (Fin 2) K :=
  AlgEquiv.ofBijective (basisM a b s t hst).liftHom (by
    have hinj := lift_injective h2 a b s t ha hb hst
    refine ⟨hinj, ?_⟩
    have hrank : Module.finrank K ℍ[K, a, b] = Module.finrank K (Matrix (Fin 2) (Fin 2) K) := by
      rw [QuaternionAlgebra.finrank_eq_four, Module.finrank_matrix, Fintype.card_fin]
      norm_num
    exact (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hrank
      (f := (basisM a b s t hst).liftHom.toLinearMap)).mp hinj)

end QuatSplit

theorem solution
    (K : Type) [Field K] (h2 : (2 : K) ≠ 0) (a b : K) (ha : a ≠ 0) (hb : b ≠ 0)
    (x₀ x₁ x₂ x₃ : K) (hx : ¬ (x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0))
    (h0 : x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0) :
    Nonempty (ℍ[K, a, b] ≃ₐ[K] Matrix (Fin 2) (Fin 2) K) := by
  obtain ⟨s, t, hst⟩ := QuatSplit.exists_sq_sub_of_isotropic h2 ha x₀ x₁ x₂ x₃ hx h0
  exact ⟨QuatSplit.algEquivMatrix h2 a b s t ha hb hst⟩

end S_QuaternionAlgebra_nonempty_algEquiv_matrix_of_normForm_eq_zero
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_nonempty_algEquiv_matrix_of_normForm_eq_zero.lean
section
set_option autoImplicit false

open scoped TensorProduct Quaternion Pointwise
open IsDedekindDomain NumberField

theorem QuaternionAlgebra.nonempty_algEquiv_matrix_of_normForm_eq_zero
    (K : Type) [Field K] (h2 : (2 : K) ≠ 0) (a b : K) (ha : a ≠ 0) (hb : b ≠ 0)
    (x₀ x₁ x₂ x₃ : K) (hx : ¬ (x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0))
    (h0 : x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0) :
    Nonempty (ℍ[K, a, b] ≃ₐ[K] Matrix (Fin 2) (Fin 2) K) := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_nonempty_algEquiv_matrix_of_normForm_eq_zero.solution

end
