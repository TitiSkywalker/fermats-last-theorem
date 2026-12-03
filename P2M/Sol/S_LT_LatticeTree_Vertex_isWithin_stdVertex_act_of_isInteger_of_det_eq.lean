import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicIntegers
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_LatticeTreeBaseChange
import P2M.Util
namespace P2MW.S_LT_LatticeTree_Vertex_isWithin_stdVertex_act_of_isInteger_of_det_eq

set_option autoImplicit false

p2m_open "LT.LatticeTree P2MW.S_LT_LatticeTree_Vertex_isWithin_stdVertex_act_of_isInteger_of_det_eq.LT.LatticeTree"
open scoped Matrix

namespace LT
p2m_export "LT" "LatticeTree.Vertex.IsWithin LatticeTree.Vertex LatticeTree.stdVertex LatticeTree.Vertex.act LatticeTree.unitOfNeZero"
namespace LatticeTree
p2m_export "LT.LatticeTree" "Vertex.IsWithin stdLattice latticeMap latticeMap_mul latticeMap_mono isFullLattice_stdLattice latticeMap_le_stdLattice_of_isInteger scalarGL scalarGL_coe scalarGL_mul scalarGL_mul_comm Vertex stdVertex Vertex.act unitOfNeZero unitOfNeZero_coe isInteger_neg latticeMap_scalarGL_eq_self_of_isUnit"
namespace CartanEasy
p2m_open "LT.LatticeTree LT"

variable {R K : Type} [CommRing R] [Field K] [Algebra R K]

theorem coe_scalarGL_det_mul_inv (g : Matrix.GeneralLinearGroup (Fin 2) K) :
    ((scalarGL (Matrix.GeneralLinearGroup.det g) * g⁻¹ : Matrix.GeneralLinearGroup (Fin 2) K) :
        Matrix (Fin 2) (Fin 2) K) = (g : Matrix (Fin 2) (Fin 2) K).adjugate := by
  have hdet : ((Matrix.GeneralLinearGroup.det g : Kˣ) : K) = (g : Matrix (Fin 2) (Fin 2) K).det := by
    simp [Matrix.GeneralLinearGroup.val_det_apply]
  have hunit : IsUnit (g : Matrix (Fin 2) (Fin 2) K).det := by
    rw [← hdet]; exact Units.isUnit _
  rw [Units.val_mul, scalarGL_coe, Matrix.smul_mul, Matrix.one_mul, Matrix.coe_units_inv, Matrix.inv_def,
    smul_smul, hdet, Ring.mul_inverse_cancel _ hunit, one_smul]

theorem isInteger_adjugate {g : Matrix.GeneralLinearGroup (Fin 2) K}
    (hint : ∀ i j, IsLocalization.IsInteger R ((g : Matrix (Fin 2) (Fin 2) K) i j)) (i j : Fin 2) :
    IsLocalization.IsInteger R ((g : Matrix (Fin 2) (Fin 2) K).adjugate i j) := by
  rw [Matrix.adjugate_fin_two]
  fin_cases i <;> fin_cases j
  · exact hint 1 1
  · exact isInteger_neg (hint 0 1)
  · exact isInteger_neg (hint 1 0)
  · exact hint 0 0

theorem latticeMap_scalarGL_det_le (g : Matrix.GeneralLinearGroup (Fin 2) K)
    (hint : ∀ i j, IsLocalization.IsInteger R ((g : Matrix (Fin 2) (Fin 2) K) i j)) :
    latticeMap (scalarGL (Matrix.GeneralLinearGroup.det g)) (stdLattice R K) ≤ latticeMap g (stdLattice R K) := by
  have hadj : latticeMap (scalarGL (Matrix.GeneralLinearGroup.det g) * g⁻¹) (stdLattice R K) ≤ stdLattice R K := by
    apply latticeMap_le_stdLattice_of_isInteger
    intro i j
    rw [coe_scalarGL_det_mul_inv]
    exact isInteger_adjugate hint i j
  have := latticeMap_mono (R := R) g hadj
  rwa [← latticeMap_mul, ← mul_assoc, ← scalarGL_mul_comm, mul_assoc, mul_inv_cancel, mul_one] at this

variable [IsFractionRing R K]

theorem isWithin_stdVertex_act {ϖ : R} (hϖ0 : ϖ ≠ 0) (g : Matrix.GeneralLinearGroup (Fin 2) K)
    (hint : ∀ i j, IsLocalization.IsInteger R ((g : Matrix (Fin 2) (Fin 2) K) i j))
    (k : ℕ) (u : Rˣ) (hdet : Matrix.det (g : Matrix (Fin 2) (Fin 2) K) = algebraMap R K u * algebraMap R K ϖ ^ k) :
    Vertex.IsWithin (unitOfNeZero (K := K) hϖ0) k (stdVertex R K) (Vertex.act g (stdVertex R K)) := by

  let uK : Kˣ := Units.map (algebraMap R K : R →* K) u
  have hsplit : Matrix.GeneralLinearGroup.det g = uK * unitOfNeZero (K := K) hϖ0 ^ k := by
    ext
    rw [Units.val_mul, Units.val_pow_eq_pow_val, unitOfNeZero_coe]
    show ((Matrix.GeneralLinearGroup.det g : Kˣ) : K) = algebraMap R K u * algebraMap R K ϖ ^ k
    rw [← hdet]
    simp [Matrix.GeneralLinearGroup.val_det_apply]
  have hlow : latticeMap (scalarGL (unitOfNeZero (K := K) hϖ0 ^ k)) (stdLattice R K) ≤ latticeMap g (stdLattice R K) := by
    have h := latticeMap_scalarGL_det_le (R := R) g hint
    rwa [hsplit, scalarGL_mul, latticeMap_mul, latticeMap_scalarGL_eq_self_of_isUnit u.isUnit rfl] at h
  exact ⟨stdLattice R K, latticeMap g (stdLattice R K), isFullLattice_stdLattice, isFullLattice_stdLattice.map g,
    rfl, rfl, hlow, latticeMap_le_stdLattice_of_isInteger hint⟩

end LT.LatticeTree.CartanEasy

p2m_open "LT.LatticeTree P2MW.S_LT_LatticeTree_Vertex_isWithin_stdVertex_act_of_isInteger_of_det_eq.LT.LatticeTree"

theorem solution
    (R K : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R] [Field K] [Algebra R K]
    [IsFractionRing R K] (ϖ : R) (hϖ : Irreducible ϖ)
    (g : Matrix.GeneralLinearGroup (Fin 2) K)
    (hint : ∀ i j, IsLocalization.IsInteger R ((g : Matrix (Fin 2) (Fin 2) K) i j))
    (k : ℕ) (u : Rˣ)
    (hdet : Matrix.det (g : Matrix (Fin 2) (Fin 2) K) = algebraMap R K u * algebraMap R K ϖ ^ k) :
    LT.LatticeTree.Vertex.IsWithin (LT.LatticeTree.unitOfNeZero (K := K) hϖ.ne_zero) k
      (LT.LatticeTree.stdVertex R K) (LT.LatticeTree.Vertex.act g (LT.LatticeTree.stdVertex R K)) :=
  LT.LatticeTree.CartanEasy.isWithin_stdVertex_act hϖ.ne_zero g hint k u hdet
