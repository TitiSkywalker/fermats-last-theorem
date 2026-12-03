import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FilteredColimits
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
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Mon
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
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Integer
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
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
import P2M.Util

namespace P2MW.S_CongruenceSubgroup_mem_or_neg_mem_Gamma1_iff_and_exists_T_zpow_S_inv_iff

set_option autoImplicit false

open scoped MatrixGroups
open Matrix

namespace GCusp

theorem coe_mul_T_zpow_mul_S_inv (β : SL(2, ℤ)) (j : ℤ) :
    ((β * ModularGroup.T ^ j * ModularGroup.S⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![-((β : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * j + (β : Matrix (Fin 2) (Fin 2) ℤ) 0 1), (β : Matrix (Fin 2) (Fin 2) ℤ) 0 0;
         -((β : Matrix (Fin 2) (Fin 2) ℤ) 1 0 * j + (β : Matrix (Fin 2) (Fin 2) ℤ) 1 1), (β : Matrix (Fin 2) (Fin 2) ℤ) 1 0] := by
  have hS : ((ModularGroup.S⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 0] := by
    rw [Matrix.SpecialLinearGroup.coe_inv, ModularGroup.coe_S, Matrix.adjugate_fin_two]
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul, ModularGroup.coe_T_zpow, hS]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

end GCusp

theorem solution
    (N : ℕ) (β : SL(2, ℤ)) :
    ((β ∈ CongruenceSubgroup.Gamma1 N ∨ -β ∈ CongruenceSubgroup.Gamma1 N) ↔
        (((β 1 0 : ℤ) : ZMod N) = 0 ∧
          (((β 0 0 : ℤ) : ZMod N) = 1 ∨ ((β 0 0 : ℤ) : ZMod N) = -1))) ∧
    ((∃ j : ℤ, β * ModularGroup.T ^ j * ModularGroup.S⁻¹ ∈ CongruenceSubgroup.Gamma1 N ∨
        -(β * ModularGroup.T ^ j * ModularGroup.S⁻¹) ∈ CongruenceSubgroup.Gamma1 N) ↔
        (((β 1 0 : ℤ) : ZMod N) = 1 ∨ ((β 1 0 : ℤ) : ZMod N) = -1)) ∧
    (∃ a b : ZMod N, a * ((β 0 0 : ℤ) : ZMod N) + b * ((β 1 0 : ℤ) : ZMod N) = 1) := by

  set a : ℤ := (β : Matrix (Fin 2) (Fin 2) ℤ) 0 0 with ha
  set b : ℤ := (β : Matrix (Fin 2) (Fin 2) ℤ) 0 1 with hb
  set c : ℤ := (β : Matrix (Fin 2) (Fin 2) ℤ) 1 0 with hc
  set d : ℤ := (β : Matrix (Fin 2) (Fin 2) ℤ) 1 1 with hd
  have hdet : a * d - b * c = 1 := by
    have h := β.det_coe
    rw [Matrix.det_fin_two] at h
    simp only [← ha, ← hb, ← hc, ← hd] at h
    linarith
  have hdetN : (a : ZMod N) * (d : ZMod N) - (b : ZMod N) * (c : ZMod N) = 1 := by
    have h := congrArg (Int.cast : ℤ → ZMod N) hdet
    push_cast at h
    exact h

  have hmem : ∀ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma1 N ↔
      (((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ℤ) : ZMod N) = 1 ∧ (((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ZMod N) = 1 ∧
        (((γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : ℤ) : ZMod N) = 0 := fun γ => CongruenceSubgroup.Gamma1_mem N γ
  have hneg : ∀ (γ : SL(2, ℤ)) (i k : Fin 2), ((-γ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) i k = -((γ : Matrix (Fin 2) (Fin 2) ℤ) i k) := by
    intro γ i k
    rw [Matrix.SpecialLinearGroup.coe_neg, Matrix.neg_apply]
  refine ⟨?_, ?_, ?_⟩
  ·
    constructor
    · rintro (h | h)
      · obtain ⟨h00, -, h10⟩ := (hmem β).mp h
        exact ⟨h10, Or.inl h00⟩
      · obtain ⟨h00, -, h10⟩ := (hmem (-β)).mp h
        rw [hneg] at h00 h10
        push_cast at h00 h10
        refine ⟨?_, Or.inr ?_⟩
        · have : ((c : ZMod N)) = 0 := by
            have h' : -(c : ZMod N) = 0 := h10
            exact neg_eq_zero.mp h'
          exact this
        · have h' : -(a : ZMod N) = 1 := h00
          have : (a : ZMod N) = -1 := by rw [← h']; ring
          exact this
    · rintro ⟨h10, h00 | h00⟩
      · left
        refine (hmem β).mpr ⟨h00, ?_, h10⟩
        have hc0 : (c : ZMod N) = 0 := h10
        have ha1 : (a : ZMod N) = 1 := h00
        have : (d : ZMod N) = 1 := by
          have h := hdetN
          rw [hc0, ha1, mul_zero, sub_zero, one_mul] at h
          exact h
        exact this
      · right
        refine (hmem (-β)).mpr ⟨?_, ?_, ?_⟩
        · rw [hneg]; push_cast
          have ha1 : (a : ZMod N) = -1 := h00
          show -(a : ZMod N) = 1
          rw [ha1, neg_neg]
        · rw [hneg]; push_cast
          have hc0 : (c : ZMod N) = 0 := h10
          have ha1 : (a : ZMod N) = -1 := h00
          show -(d : ZMod N) = 1
          have h := hdetN
          rw [hc0, ha1, mul_zero, sub_zero] at h
          linear_combination h
        · rw [hneg]; push_cast
          have hc0 : (c : ZMod N) = 0 := h10
          show -(c : ZMod N) = 0
          rw [hc0, neg_zero]
  ·
    constructor
    · rintro ⟨j, h | h⟩
      · obtain ⟨-, h11, -⟩ := (hmem _).mp h
        rw [GCusp.coe_mul_T_zpow_mul_S_inv] at h11
        simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_one, Matrix.cons_val_fin_one] at h11
        exact Or.inl h11
      · obtain ⟨-, h11, -⟩ := (hmem _).mp h
        rw [hneg, GCusp.coe_mul_T_zpow_mul_S_inv] at h11
        simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_one, Matrix.cons_val_fin_one] at h11
        push_cast at h11
        right
        have h' : -(c : ZMod N) = 1 := h11
        rw [← h']; ring
    · rintro (h10 | h10)
      ·
        refine ⟨-d, Or.inl ((hmem _).mpr ?_)⟩
        rw [GCusp.coe_mul_T_zpow_mul_S_inv]
        simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_one, Matrix.cons_val_zero, Matrix.cons_val_fin_one]
        push_cast
        have hc1 : (c : ZMod N) = 1 := h10
        refine ⟨?_, hc1, ?_⟩
        ·
          have h := hdetN
          rw [hc1, mul_one] at h
          linear_combination h
        ·
          rw [hc1]; ring
      ·
        refine ⟨d, Or.inr ((hmem _).mpr ?_)⟩
        rw [hneg, hneg, hneg, GCusp.coe_mul_T_zpow_mul_S_inv]
        simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_one, Matrix.cons_val_zero, Matrix.cons_val_fin_one]
        push_cast
        have hc1 : (c : ZMod N) = -1 := h10
        refine ⟨?_, ?_, ?_⟩
        ·
          have h := hdetN
          rw [hc1] at h
          linear_combination h
        · rw [hc1]; ring
        · rw [hc1]; ring
  ·
    exact ⟨(d : ZMod N), -(b : ZMod N), by linear_combination hdetN⟩

end S_CongruenceSubgroup_mem_or_neg_mem_Gamma1_iff_and_exists_T_zpow_S_inv_iff
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_mem_or_neg_mem_Gamma1_iff_and_exists_T_zpow_S_inv_iff.lean
section
set_option autoImplicit false
open scoped MatrixGroups in

theorem CongruenceSubgroup.mem_or_neg_mem_Gamma1_iff_and_exists_T_zpow_S_inv_iff
    (N : ℕ) (β : SL(2, ℤ)) :
    ((β ∈ CongruenceSubgroup.Gamma1 N ∨ -β ∈ CongruenceSubgroup.Gamma1 N) ↔
        (((β 1 0 : ℤ) : ZMod N) = 0 ∧
          (((β 0 0 : ℤ) : ZMod N) = 1 ∨ ((β 0 0 : ℤ) : ZMod N) = -1))) ∧
    ((∃ j : ℤ, β * ModularGroup.T ^ j * ModularGroup.S⁻¹ ∈ CongruenceSubgroup.Gamma1 N ∨
        -(β * ModularGroup.T ^ j * ModularGroup.S⁻¹) ∈ CongruenceSubgroup.Gamma1 N) ↔
        (((β 1 0 : ℤ) : ZMod N) = 1 ∨ ((β 1 0 : ℤ) : ZMod N) = -1)) ∧
    (∃ a b : ZMod N, a * ((β 0 0 : ℤ) : ZMod N) + b * ((β 1 0 : ℤ) : ZMod N) = 1) := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_mem_or_neg_mem_Gamma1_iff_and_exists_T_zpow_S_inv_iff.solution

end
