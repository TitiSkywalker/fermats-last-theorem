import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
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
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Archimedean.Hom
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.MetricSpace.Bilipschitz
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Matrix_exists_upperTriangular_pos_diag_mul_orthogonal_eq_of_det_ne_zero

set_option autoImplicit false

open scoped InnerProductSpace
open InnerProductSpace

namespace IwasawaAux

theorem main (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.det ≠ 0) :
    ∃ b o : Matrix (Fin n) (Fin n) ℝ,
      (∀ i j : Fin n, j < i → b i j = 0) ∧ (∀ i : Fin n, 0 < b i i) ∧
      (∀ i j : Fin n, ∑ a : Fin n, o a i * o a j = if i = j then 1 else 0) ∧ A = b * o := by
  classical

  let f : Fin n → EuclideanSpace ℝ (Fin n) := fun i => WithLp.toLp 2 (A (Fin.rev i))
  have hf_apply : ∀ i c, f i c = A (Fin.rev i) c := fun i c => rfl

  have hli : LinearIndependent ℝ f := by
    have h1 : LinearIndependent ℝ (fun i => A i) := Matrix.linearIndependent_rows_of_det_ne_zero hA
    have h2 : LinearIndependent ℝ (fun i => A (Fin.rev i)) := (linearIndependent_equiv Fin.revPerm).2 h1
    exact LinearIndependent.of_comp (EuclideanSpace.equiv (Fin n) ℝ).toLinearEquiv.toLinearMap h2
  have hcard : Module.finrank ℝ (EuclideanSpace ℝ (Fin n)) = Fintype.card (Fin n) := by
    rw [finrank_euclideanSpace_fin, Fintype.card_fin]
  let U : OrthonormalBasis (Fin n) ℝ (EuclideanSpace ℝ (Fin n)) := gramSchmidtOrthonormalBasis hcard f
  have hU : ∀ i, U i = gramSchmidtNormed ℝ f i := fun i =>
    gramSchmidtOrthonormalBasis_apply hcard (by
      intro h0
      have := gramSchmidtNormed_unit_length (𝕜 := ℝ) i hli
      rw [h0, norm_zero] at this
      exact zero_ne_one this)

  let o : Matrix (Fin n) (Fin n) ℝ := fun j c => U (Fin.rev j) c
  let b : Matrix (Fin n) (Fin n) ℝ := fun i j => ⟪f (Fin.rev i), U (Fin.rev j)⟫_ℝ
  have hinner : ∀ x y : EuclideanSpace ℝ (Fin n), ⟪x, y⟫_ℝ = ∑ c, x c * y c := fun x y => by
    rw [PiLp.inner_apply]
    exact Finset.sum_congr rfl fun c _ => by simp [mul_comm]
  refine ⟨b, o, ?_, ?_, ?_, ?_⟩
  ·
    intro i j hji
    show ⟪f (Fin.rev i), U (Fin.rev j)⟫_ℝ = 0
    rw [real_inner_comm]
    exact gramSchmidtOrthonormalBasis_inv_triangular hcard f (Fin.rev_lt_rev.2 hji)
  ·
    intro i
    show 0 < ⟪f (Fin.rev i), U (Fin.rev i)⟫_ℝ
    set m := Fin.rev i
    have hgs : gramSchmidt ℝ f m ≠ 0 := gramSchmidt_ne_zero m hli
    have hkey : ⟪f m, gramSchmidt ℝ f m⟫_ℝ = ‖gramSchmidt ℝ f m‖ ^ 2 := by
      conv_lhs => rw [gramSchmidt_def'' ℝ f m]
      rw [inner_add_left, real_inner_self_eq_norm_sq, sum_inner]
      rw [Finset.sum_eq_zero, add_zero]
      intro k hk
      rw [real_inner_smul_left, gramSchmidt_orthogonal ℝ f (Finset.mem_Iio.1 hk).ne, mul_zero]
    have hn : 0 < ‖gramSchmidt ℝ f m‖ := norm_pos_iff.2 hgs
    rw [hU, gramSchmidtNormed, real_inner_smul_right, hkey]
    simp only [RCLike.ofReal_real_eq_id, id_eq]
    positivity
  ·
    have hrow : o * o.transpose = 1 := by
      ext i j
      rw [Matrix.mul_apply, Matrix.one_apply]
      have := (orthonormal_iff_ite.1 U.orthonormal) (Fin.rev i) (Fin.rev j)
      rw [hinner] at this
      simp only [Matrix.transpose_apply]
      rw [show (∑ c, o i c * o j c) = ∑ c, U (Fin.rev i) c * U (Fin.rev j) c from rfl, this]
      simp [Fin.rev_inj]
    have hcol : o.transpose * o = 1 := mul_eq_one_comm.1 hrow
    intro i j
    have := congrFun (congrFun hcol i) j
    rw [Matrix.mul_apply, Matrix.one_apply] at this
    simpa only [Matrix.transpose_apply] using this
  ·
    ext i c
    rw [Matrix.mul_apply]
    show A i c = ∑ j, ⟪f (Fin.rev i), U (Fin.rev j)⟫_ℝ * U (Fin.rev j) c
    have hsum : (∑ j, ⟪U j, f (Fin.rev i)⟫_ℝ • U j) = f (Fin.rev i) := U.sum_repr' (f (Fin.rev i))
    have h2 : (f (Fin.rev i)) c = A i c := by rw [hf_apply, Fin.rev_rev]
    rw [Fintype.sum_equiv Fin.revPerm (fun j => ⟪f (Fin.rev i), U (Fin.rev j)⟫_ℝ * U (Fin.rev j) c)
        (fun j => ⟪U j, f (Fin.rev i)⟫_ℝ * U j c) (fun j => by simp [Fin.revPerm_apply, real_inner_comm])]
    rw [← h2]
    conv_lhs => rw [← hsum]
    simp

end IwasawaAux

theorem solution (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.det ≠ 0) :
    ∃ b o : Matrix (Fin n) (Fin n) ℝ,
      (∀ i j : Fin n, j < i → b i j = 0) ∧ (∀ i : Fin n, 0 < b i i) ∧
      (∀ i j : Fin n, ∑ a : Fin n, o a i * o a j = if i = j then 1 else 0) ∧ A = b * o :=
  IwasawaAux.main n A hA

end S_Matrix_exists_upperTriangular_pos_diag_mul_orthogonal_eq_of_det_ne_zero
end P2MW

-- merged from Theorems/Thm_Matrix_exists_upperTriangular_pos_diag_mul_orthogonal_eq_of_det_ne_zero.lean
section
set_option autoImplicit false

theorem Matrix.exists_upperTriangular_pos_diag_mul_orthogonal_eq_of_det_ne_zero
    (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.det ≠ 0) :
    ∃ b o : Matrix (Fin n) (Fin n) ℝ,
      (∀ i j : Fin n, j < i → b i j = 0) ∧ (∀ i : Fin n, 0 < b i i) ∧
      (∀ i j : Fin n, ∑ a : Fin n, o a i * o a j = if i = j then 1 else 0) ∧ A = b * o := by p2m_exact_reverting @_root_.P2MW.S_Matrix_exists_upperTriangular_pos_diag_mul_orthogonal_eq_of_det_ne_zero.solution

end
