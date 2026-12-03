import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_Matrix_finrank_ker_eq_one_and_iff_det_eq_zero_and_of_mul_eq_zero

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {K : Type} [Field K] (T : Matrix (Fin 2) (Fin 2) K) (a b : K)
    (hT : (T - a • (1 : Matrix (Fin 2) (Fin 2) K)) * (T - b • (1 : Matrix (Fin 2) (Fin 2) K)) = 0) (hab : a ≠ b) :
    (Module.finrank K (LinearMap.ker (Matrix.mulVecLin (T - a • (1 : Matrix (Fin 2) (Fin 2) K)))) = 1 ∧
      Module.finrank K (LinearMap.ker (Matrix.mulVecLin (T - b • (1 : Matrix (Fin 2) (Fin 2) K)))) = 1) ↔
    ((T - a • (1 : Matrix (Fin 2) (Fin 2) K)).det = 0 ∧ (T - b • (1 : Matrix (Fin 2) (Fin 2) K)).det = 0) := by
  classical

  have hdet : ∀ M : Matrix (Fin 2) (Fin 2) K,
      M.det = 0 ↔ Module.finrank K ↥(LinearMap.ker M.mulVecLin) ≠ 0 := by
    intro M
    rw [Ne, Submodule.finrank_eq_zero, ← Ne, Submodule.ne_bot_iff, ← Matrix.exists_mulVec_eq_zero_iff]
    constructor
    · rintro ⟨v, hv0, hv⟩
      exact ⟨v, by rwa [LinearMap.mem_ker, Matrix.mulVecLin_apply], hv0⟩
    · rintro ⟨v, hv, hv0⟩
      exact ⟨v, hv0, by rwa [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hv⟩

  have hinf : LinearMap.ker (T - a • (1 : Matrix (Fin 2) (Fin 2) K)).mulVecLin ⊓
      LinearMap.ker (T - b • (1 : Matrix (Fin 2) (Fin 2) K)).mulVecLin = ⊥ := by
    rw [eq_bot_iff]
    intro v hv
    rw [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.mem_ker, Matrix.mulVecLin_apply,
      Matrix.mulVecLin_apply] at hv
    have h2 : ((T - a • (1 : Matrix (Fin 2) (Fin 2) K)) - (T - b • (1 : Matrix (Fin 2) (Fin 2) K))).mulVec v = 0 := by
      rw [Matrix.sub_mulVec, hv.1, hv.2, sub_zero]
    rw [sub_sub_sub_cancel_left, ← sub_smul, Matrix.smul_mulVec, Matrix.one_mulVec] at h2
    exact (Submodule.mem_bot K).mpr ((smul_eq_zero.mp h2).resolve_left (sub_ne_zero.mpr (Ne.symm hab)))

  have hsum : Module.finrank K ↥(LinearMap.ker (T - a • (1 : Matrix (Fin 2) (Fin 2) K)).mulVecLin) +
      Module.finrank K ↥(LinearMap.ker (T - b • (1 : Matrix (Fin 2) (Fin 2) K)).mulVecLin) ≤ 2 := by
    have h := Submodule.finrank_sup_add_finrank_inf_eq
      (LinearMap.ker (T - a • (1 : Matrix (Fin 2) (Fin 2) K)).mulVecLin)
      (LinearMap.ker (T - b • (1 : Matrix (Fin 2) (Fin 2) K)).mulVecLin)
    rw [hinf, finrank_bot, add_zero] at h
    rw [← h]
    exact (Submodule.finrank_le _).trans (Module.finrank_fin_fun K).le
  have ha := hdet (T - a • (1 : Matrix (Fin 2) (Fin 2) K))
  have hb := hdet (T - b • (1 : Matrix (Fin 2) (Fin 2) K))
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨ha.mpr (by rw [h1]; exact one_ne_zero), hb.mpr (by rw [h2]; exact one_ne_zero)⟩
  · rintro ⟨h1, h2⟩
    have h1' := ha.mp h1
    have h2' := hb.mp h2
    omega

end S_Matrix_finrank_ker_eq_one_and_iff_det_eq_zero_and_of_mul_eq_zero
end P2MW

-- merged from Theorems/Thm_Matrix_finrank_ker_eq_one_and_iff_det_eq_zero_and_of_mul_eq_zero.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Matrix.finrank_ker_eq_one_and_iff_det_eq_zero_and_of_mul_eq_zero
    {K : Type} [Field K] (T : Matrix (Fin 2) (Fin 2) K) (a b : K)
    (hT : (T - a • (1 : Matrix (Fin 2) (Fin 2) K)) * (T - b • (1 : Matrix (Fin 2) (Fin 2) K)) = 0) (hab : a ≠ b) :
    (Module.finrank K (LinearMap.ker (Matrix.mulVecLin (T - a • (1 : Matrix (Fin 2) (Fin 2) K)))) = 1 ∧
      Module.finrank K (LinearMap.ker (Matrix.mulVecLin (T - b • (1 : Matrix (Fin 2) (Fin 2) K)))) = 1) ↔
    ((T - a • (1 : Matrix (Fin 2) (Fin 2) K)).det = 0 ∧ (T - b • (1 : Matrix (Fin 2) (Fin 2) K)).det = 0) := by p2m_exact_reverting @_root_.P2MW.S_Matrix_finrank_ker_eq_one_and_iff_det_eq_zero_and_of_mul_eq_zero.solution

end
