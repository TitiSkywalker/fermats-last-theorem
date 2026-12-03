import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic.LinearCombination
import P2M.Util
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_Matrix_exists_specialLinearGroup_mul_upperTriangular

p2m_open "Matrix P2MW.S_Matrix_exists_specialLinearGroup_mul_upperTriangular.Matrix"

namespace Matrix
p2m_export "Matrix" "SpecialLinearGroup.coe_mul ext row SpecialLinearGroup det_fin_two SpecialLinearGroup.coe_one det_fin_two_of det_mul det of mul_apply"
p2m_open "Matrix"

theorem S06W2.exists_specialLinearGroup_mul_upperTriangular (M : Matrix (Fin 2) (Fin 2) ℤ) (hM : M.det ≠ 0) :
    ∃ (B : SpecialLinearGroup (Fin 2) ℤ) (a b d : ℤ), 0 < a ∧ 0 ≤ b ∧ b < |d| ∧ a * d = M.det ∧
      M = (B : Matrix (Fin 2) (Fin 2) ℤ) * !![a, b; 0, d] := by

  set x := M 0 0 with hx
  set y := M 1 0 with hy
  have hxy : ¬ (x = 0 ∧ y = 0) := by
    rintro ⟨h0, h1⟩
    apply hM
    rw [det_fin_two, ← hx, ← hy, h0, h1, zero_mul, mul_zero, sub_zero]
  set g : ℤ := (Int.gcd x y : ℤ) with hg
  have hg0 : 0 < g := by
    rw [hg, Int.natCast_pos, Int.gcd_pos_iff]
    tauto
  obtain ⟨x', hx'⟩ : (g : ℤ) ∣ x := Int.gcd_dvd_left x y
  obtain ⟨y', hy'⟩ : (g : ℤ) ∣ y := Int.gcd_dvd_right x y

  set u := Int.gcdA x y
  set v := Int.gcdB x y
  have hbez : x * u + y * v = g := (Int.gcd_eq_gcd_ab x y).symm
  have hbez' : x' * u + y' * v = 1 := by
    rw [hx', hy'] at hbez
    have h0 : g * (x' * u + y' * v - 1) = 0 := by linear_combination hbez
    rcases mul_eq_zero.mp h0 with h | h
    · exact absurd h hg0.ne'
    · linear_combination h

  let B₀ : SpecialLinearGroup (Fin 2) ℤ :=
    ⟨!![u, v; -y', x'], by rw [det_fin_two_of]; linear_combination hbez'⟩
  set b' := u * M 0 1 + v * M 1 1 with hb'
  set d := -y' * M 0 1 + x' * M 1 1 with hd
  have hkey : (B₀ : Matrix (Fin 2) (Fin 2) ℤ) * M = !![g, b'; 0, d] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [B₀, Matrix.mul_apply, Fin.sum_univ_two, ← hx, ← hy, hx', hy', hb', hd] <;> ring_nf
    · linear_combination (g : ℤ) * hbez'

  have hdet : g * d = M.det := by
    have := congrArg Matrix.det hkey
    rw [det_mul, B₀.prop, one_mul, det_fin_two_of, mul_zero, sub_zero] at this
    exact this.symm
  have hd0 : d ≠ 0 := by intro h0; exact hM (by rw [← hdet, h0, mul_zero])

  set q := b' / d
  set r := b' % d
  have hr0 : 0 ≤ r := Int.emod_nonneg _ hd0
  have hrd : r < |d| := Int.emod_lt_abs _ hd0
  have hbqr : b' = r + d * q := by
    have := Int.mul_ediv_add_emod b' d
    linear_combination -this
  let T : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, q; 0, 1], by rw [det_fin_two_of]; ring⟩
  have hT : (T : Matrix (Fin 2) (Fin 2) ℤ) * !![g, r; 0, d] = !![g, b'; 0, d] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [T, Matrix.mul_apply, Fin.sum_univ_two, hbqr]
    ring
  refine ⟨B₀⁻¹ * T, g, r, d, hg0, hr0, hrd, hdet, ?_⟩
  rw [SpecialLinearGroup.coe_mul, Matrix.mul_assoc, hT, ← hkey, ← Matrix.mul_assoc,
    ← SpecialLinearGroup.coe_mul, inv_mul_cancel, SpecialLinearGroup.coe_one, Matrix.one_mul]

end Matrix

theorem solution (M : Matrix (Fin 2) (Fin 2) ℤ) (hM : M.det ≠ 0) : ∃ (B : Matrix.SpecialLinearGroup (Fin 2) ℤ) (a b d : ℤ), 0 < a ∧ 0 ≤ b ∧ b < |d| ∧ a * d = M.det ∧ M = (B : Matrix (Fin 2) (Fin 2) ℤ) * !![a, b; 0, d] :=
  Matrix.S06W2.exists_specialLinearGroup_mul_upperTriangular M hM

end S_Matrix_exists_specialLinearGroup_mul_upperTriangular
end P2MW

-- merged from Theorems/Thm_Matrix_exists_specialLinearGroup_mul_upperTriangular.lean
section
theorem Matrix.exists_specialLinearGroup_mul_upperTriangular (M : Matrix (Fin 2) (Fin 2) ℤ) (hM : M.det ≠ 0) : ∃ (B : Matrix.SpecialLinearGroup (Fin 2) ℤ) (a b d : ℤ), 0 < a ∧ 0 ≤ b ∧ b < |d| ∧ a * d = M.det ∧ M = (B : Matrix (Fin 2) (Fin 2) ℤ) * !![a, b; 0, d] := by p2m_exact_reverting @_root_.P2MW.S_Matrix_exists_specialLinearGroup_mul_upperTriangular.solution

end
