import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_mvPolynomial_forall_eval_eq_norm_det_sum_smul

set_option autoImplicit false

open MvPolynomial

namespace P2mPoly

variable (E : Type) [CommRing E] [Algebra ℝ E] [Module.Free ℝ E] [Module.Finite ℝ E]
  (m : Type) [Fintype m] [DecidableEq m] (n : ℕ) (e : Fin n → Matrix m m E)

noncomputable def genMat : Matrix m m (MvPolynomial (Fin n) E) :=
  ∑ a, (X a : MvPolynomial (Fin n) E) • (e a).map (C : E → MvPolynomial (Fin n) E)

noncomputable def genDet : MvPolynomial (Fin n) E := (genMat E m n e).det

noncomputable def evE (c : Fin n → ℝ) : MvPolynomial (Fin n) E →+* E :=
  MvPolynomial.eval fun a => algebraMap ℝ E (c a)

theorem evE_genMat (c : Fin n → ℝ) :
    (evE E n c).mapMatrix (genMat E m n e) = ∑ a, c a • e a := by
  ext p q
  rw [RingHom.mapMatrix_apply, Matrix.map_apply]
  simp only [genMat, Matrix.sum_apply, Matrix.smul_apply, Matrix.map_apply, smul_eq_mul]
  rw [map_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [map_mul, evE, MvPolynomial.eval_X, MvPolynomial.eval_C, Algebra.smul_def]

theorem evE_genDet (c : Fin n → ℝ) : evE E n c (genDet E m n e) = (∑ a, c a • e a).det := by
  rw [genDet, RingHom.map_det, evE_genMat]

theorem evE_eq_sum (c : Fin n → ℝ) (D : MvPolynomial (Fin n) E) :
    evE E n c D = ∑ s ∈ D.support, (s.prod fun a k => c a ^ k) • MvPolynomial.coeff s D := by
  conv_lhs => rw [MvPolynomial.as_sum D]
  rw [map_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [evE, MvPolynomial.eval_monomial, Algebra.smul_def, mul_comm]
  congr 1
  rw [Finsupp.prod, Finsupp.prod, map_prod]
  exact Finset.prod_congr rfl fun a _ => by rw [map_pow]

variable {κ : Type} [Fintype κ] [DecidableEq κ] (b : Module.Basis κ ℝ E)

noncomputable def lmPoly : Matrix κ κ (MvPolynomial (Fin n) ℝ) :=
  ∑ s ∈ (genDet E m n e).support,
    (Algebra.leftMulMatrix b (MvPolynomial.coeff s (genDet E m n e))).map fun r => MvPolynomial.monomial s r

theorem eval_lmPoly (c : Fin n → ℝ) :
    (MvPolynomial.eval c).mapMatrix (lmPoly E m n e b) =
      Algebra.leftMulMatrix b (evE E n c (genDet E m n e)) := by
  rw [evE_eq_sum, map_sum]
  ext k l
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, lmPoly, Matrix.sum_apply, map_sum,
    MvPolynomial.eval_monomial, map_smul, Matrix.smul_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun s _ => ?_
  ring

end P2mPoly

open P2mPoly in
theorem solution
    (E : Type) [CommRing E] [Algebra ℝ E] [Module.Free ℝ E] [Module.Finite ℝ E]
    (m : Type) [Fintype m] [DecidableEq m]
    (n : ℕ) (e : Fin n → Matrix m m E) :
    ∃ P : MvPolynomial (Fin n) ℝ, ∀ c : Fin n → ℝ,
      MvPolynomial.eval c P = Algebra.norm ℝ (Matrix.det (∑ a, c a • e a)) := by
  classical
  let b := Module.Free.chooseBasis ℝ E
  refine ⟨(lmPoly E m n e b).det, fun c => ?_⟩
  rw [RingHom.map_det, eval_lmPoly, ← Algebra.norm_eq_matrix_det b, evE_genDet]

end S_Algebra_exists_mvPolynomial_forall_eval_eq_norm_det_sum_smul
end P2MW

-- merged from Theorems/Thm_Algebra_exists_mvPolynomial_forall_eval_eq_norm_det_sum_smul.lean
section
set_option autoImplicit false

theorem Algebra.exists_mvPolynomial_forall_eval_eq_norm_det_sum_smul
    (E : Type) [CommRing E] [Algebra ℝ E] [Module.Free ℝ E] [Module.Finite ℝ E]
    (m : Type) [Fintype m] [DecidableEq m]
    (n : ℕ) (e : Fin n → Matrix m m E) :
    ∃ P : MvPolynomial (Fin n) ℝ, ∀ c : Fin n → ℝ,
      MvPolynomial.eval c P = Algebra.norm ℝ (Matrix.det (∑ a, c a • e a)) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_mvPolynomial_forall_eval_eq_norm_det_sum_smul.solution

end
