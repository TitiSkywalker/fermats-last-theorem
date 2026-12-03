import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Action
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CerednikDrinfeld_SpecialModule_exists_forall_apply_eq_mul_dotProduct_mulVec_of_forall_apply_mulVec_eq_apply_inv_mul_adjugate_mul_mulVec

set_option autoImplicit false

theorem solution
    (k : Type) [Field k] (μ : Matrix (Fin 2) (Fin 2) k) (htr : μ.trace = 0) (hdet : μ.det ≠ 0)
    (b : (Fin 2 → k) →ₗ[k] (Fin 2 → k) →ₗ[k] k)
    (hb : ∀ (x : Matrix (Fin 2) (Fin 2) k) (v w : Fin 2 → k),
      b (x.mulVec v) w = b v ((μ⁻¹ * x.adjugate * μ).mulVec w)) :
    ∃ c : k, ∀ v w : Fin 2 → k,
      b v w = c * dotProduct v ((!![0, 1; -1, 0] * μ).mulVec w) := by
  classical
  have hμu : IsUnit μ.det := isUnit_iff_ne_zero.mpr hdet
  have hμinv : ∀ z : Fin 2 → k, μ.mulVec (μ⁻¹.mulVec z) = z := fun z => by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hμu, Matrix.one_mulVec]

  have key : ∀ (A : Matrix (Fin 2) (Fin 2) k) (v w : Fin 2 → k),
      b (A.mulVec v) w = b v (μ⁻¹.mulVec (A.adjugate.mulVec (μ.mulVec w))) := by
    intro A v w
    rw [hb, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]

  have hmv : ∀ (A : Matrix (Fin 2) (Fin 2) k) (z : Fin 2 → k) (i : Fin 2),
      A.mulVec z i = A i 0 * z 0 + A i 1 * z 1 := by
    intro A z i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  have hv0 : ∀ c : k, (![0, c] : Fin 2 → k) = c • ![0, 1] := fun c => by
    ext i; fin_cases i <;> simp
  have hv1 : ∀ c : k, (![c, 0] : Fin 2 → k) = c • ![1, 0] := fun c => by
    ext i; fin_cases i <;> simp
  have hA00v : ∀ v : Fin 2 → k, (!![(1 : k), 0; 0, 0]).mulVec v = ![v 0, 0] := fun v => by
    ext i; fin_cases i <;> simp [hmv]
  have hA11v : ∀ v : Fin 2 → k, (!![(0 : k), 0; 0, 1]).mulVec v = ![0, v 1] := fun v => by
    ext i; fin_cases i <;> simp [hmv]
  have hA01v : ∀ v : Fin 2 → k, (!![(0 : k), 1; 0, 0]).mulVec v = ![v 1, 0] := fun v => by
    ext i; fin_cases i <;> simp [hmv]
  have hA01nv : ∀ v : Fin 2 → k, (!![(0 : k), -1; 0, 0]).mulVec v = ![-v 1, 0] := fun v => by
    ext i; fin_cases i <;> simp [hmv]
  have hadj00 : (!![(1 : k), 0; 0, 0]).adjugate = !![(0 : k), 0; 0, 1] := by
    rw [Matrix.adjugate_fin_two_of]; norm_num
  have hadj11 : (!![(0 : k), 0; 0, 1]).adjugate = !![(1 : k), 0; 0, 0] := by
    rw [Matrix.adjugate_fin_two_of]; norm_num
  have hadj01 : (!![(0 : k), 1; 0, 0]).adjugate = !![(0 : k), -1; 0, 0] := by
    rw [Matrix.adjugate_fin_two_of]; norm_num
  set u₀ : Fin 2 → k := μ⁻¹.mulVec ![1, 0] with hu₀
  set u₁ : Fin 2 → k := μ⁻¹.mulVec ![0, 1] with hu₁
  set α : k := b ![1, 0] u₁ with hα
  set β : k := b ![0, 1] u₀ with hβ

  have hE3 : ∀ w, b ![1, 0] w = (μ.mulVec w) 1 * α := by
    intro w
    have h := key !![(1 : k), 0; 0, 0] ![1, 0] w
    rw [hadj00, hA00v, hA11v, hv0 ((μ.mulVec w) 1), Matrix.mulVec_smul, map_smul, smul_eq_mul] at h
    simp only [Matrix.cons_val_zero] at h
    exact h

  have hE4 : ∀ w, b ![0, 1] w = (μ.mulVec w) 0 * β := by
    intro w
    have h := key !![(0 : k), 0; 0, 1] ![0, 1] w
    rw [hadj11, hA11v, hA00v, hv1 ((μ.mulVec w) 0), Matrix.mulVec_smul, map_smul, smul_eq_mul] at h
    simp only [Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_zero] at h
    exact h

  have hE5 : ∀ w, b ![1, 0] w = -(μ.mulVec w) 1 * β := by
    intro w
    have h := key !![(0 : k), 1; 0, 0] ![0, 1] w
    rw [hadj01, hA01v, hA01nv, hv1 (-(μ.mulVec w) 1), Matrix.mulVec_smul, map_smul, smul_eq_mul] at h
    simp only [Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_zero] at h
    exact h
  have hαβ : α = -β := by
    have h3 := hE3 (μ⁻¹.mulVec ![0, 1])
    have h5 := hE5 (μ⁻¹.mulVec ![0, 1])
    rw [hμinv] at h3 h5
    simp only [Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_zero, one_mul, neg_mul] at h3 h5
    rw [← h3, h5]

  have hbv : ∀ x y : Fin 2 → k, b x y = x 0 * b ![1, 0] y + x 1 * b ![0, 1] y := by
    intro x y
    have hx : x = x 0 • ![1, 0] + x 1 • ![0, 1] := by ext i; fin_cases i <;> simp
    conv_lhs => rw [hx]
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]

  have hJ : ∀ w : Fin 2 → k, (!![(0 : k), 1; -1, 0] * μ).mulVec w = ![(μ.mulVec w) 1, -(μ.mulVec w) 0] := by
    intro w
    rw [← Matrix.mulVec_mulVec]
    ext i; fin_cases i <;> simp [hmv]
  refine ⟨α, fun v w => ?_⟩
  rw [hbv v w, hE3, hE4, hJ]
  simp only [dotProduct, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
  rw [hαβ]
  ring

end S_CerednikDrinfeld_SpecialModule_exists_forall_apply_eq_mul_dotProduct_mulVec_of_forall_apply_mulVec_eq_apply_inv_mul_adjugate_mul_mulVec
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_SpecialModule_exists_forall_apply_eq_mul_dotProduct_mulVec_of_forall_apply_mulVec_eq_apply_inv_mul_adjugate_mul_mulVec.lean
section
set_option autoImplicit false

theorem CerednikDrinfeld.SpecialModule.exists_forall_apply_eq_mul_dotProduct_mulVec_of_forall_apply_mulVec_eq_apply_inv_mul_adjugate_mul_mulVec
    (k : Type) [Field k] (μ : Matrix (Fin 2) (Fin 2) k) (htr : μ.trace = 0) (hdet : μ.det ≠ 0)
    (b : (Fin 2 → k) →ₗ[k] (Fin 2 → k) →ₗ[k] k)
    (hb : ∀ (x : Matrix (Fin 2) (Fin 2) k) (v w : Fin 2 → k),
      b (x.mulVec v) w = b v ((μ⁻¹ * x.adjugate * μ).mulVec w)) :
    ∃ c : k, ∀ v w : Fin 2 → k,
      b v w = c * dotProduct v ((!![0, 1; -1, 0] * μ).mulVec w) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_SpecialModule_exists_forall_apply_eq_mul_dotProduct_mulVec_of_forall_apply_mulVec_eq_apply_inv_mul_adjugate_mul_mulVec.solution

end
