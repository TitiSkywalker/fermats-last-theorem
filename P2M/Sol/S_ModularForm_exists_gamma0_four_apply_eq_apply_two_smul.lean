import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul
set_option autoImplicit false

p2m_open_scoped "MatrixGroups ModularForm P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.ModularForm Pointwise"
open UpperHalfPlane

noncomputable section

namespace ModularForm
p2m_export "ModularForm" "translate holo' slash_def ext IsGLPos.smul_apply smul_apply bdd_at_cusps' coe_translate"
namespace LevelTwoDegeneracy
p2m_open "ModularForm"

def restrict {k : ℤ} {Γ Γ' : Subgroup (GL (Fin 2) ℝ)} (h : Γ' ≤ Γ) (F : ModularForm Γ k) :
    ModularForm Γ' k where
  toFun := F
  slash_action_eq' γ hγ := SlashInvariantForm.slash_action_eqn F γ (h hγ)
  holo' := F.holo'
  bdd_at_cusps' hc := F.bdd_at_cusps' (hc.mono h)

@[scoped simp] theorem coe_restrict {k : ℤ} {Γ Γ' : Subgroup (GL (Fin 2) ℝ)} (h : Γ' ≤ Γ)
    (F : ModularForm Γ k) : ⇑(restrict h F) = ⇑F := rfl

def gTwo : GL (Fin 2) ℝ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(2 : ℝ), 0; 0, 1] (by norm_num [Matrix.det_fin_two_of])

@[scoped simp] theorem val_gTwo : (gTwo : Matrix (Fin 2) (Fin 2) ℝ) = !![(2 : ℝ), 0; 0, 1] := rfl

theorem det_gTwo : (Matrix.GeneralLinearGroup.det gTwo : ℝ) = 2 := by
  simp [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two_of]

theorem Gamma0_four_le :
    ((CongruenceSubgroup.Gamma0 4 : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ)) ≤
      ConjAct.toConjAct gTwo⁻¹ • (𝒮ℒ : Subgroup (GL (Fin 2) ℝ)) := by
  rintro _ ⟨A, hA, rfl⟩
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ConjAct.toConjAct_inv, inv_inv,
    ConjAct.toConjAct_smul]
  have h4 : (4 : ℤ) ∣ (A : Matrix (Fin 2) (Fin 2) ℤ) 1 0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ 4).mp (CongruenceSubgroup.Gamma0_mem.mp hA)
  obtain ⟨c', hc'⟩ : (2 : ℤ) ∣ (A : Matrix (Fin 2) (Fin 2) ℤ) 1 0 := (by norm_num : (2:ℤ) ∣ 4).trans h4
  have hdet : (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * (A : Matrix (Fin 2) (Fin 2) ℤ) 1 1 -
      (A : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * (A : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 1 := by
    rw [← Matrix.det_fin_two, A.det_coe]
  let B : SL(2, ℤ) := ⟨!![(A : Matrix (Fin 2) (Fin 2) ℤ) 0 0, 2 * (A : Matrix (Fin 2) (Fin 2) ℤ) 0 1;
      c', (A : Matrix (Fin 2) (Fin 2) ℤ) 1 1], by
    rw [Matrix.det_fin_two_of]
    linear_combination hdet + (A : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * hc'⟩
  refine ⟨B, ?_⟩
  show Matrix.SpecialLinearGroup.mapGL ℝ B = gTwo * Matrix.SpecialLinearGroup.mapGL ℝ A * gTwo⁻¹
  rw [eq_mul_inv_iff_mul_eq]
  apply Units.ext
  simp only [Units.val_mul, Matrix.SpecialLinearGroup.mapGL_coe_matrix, val_gTwo]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, B, hc', mul_comm]

theorem gTwo_smul (z : ℍ) : gTwo • z = (⟨2, two_pos⟩ : {x : ℝ // 0 < x}) • z := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_smul_of_det_pos (by rw [det_gTwo]; norm_num), UpperHalfPlane.coe_pos_real_smul]
  simp [UpperHalfPlane.num, UpperHalfPlane.denom]

theorem slash_gTwo_apply (k : ℤ) (f : ℍ → ℂ) (z : ℍ) :
    (f ∣[k] gTwo) z = (2 : ℂ) ^ (k - 1) * f ((⟨2, two_pos⟩ : {x : ℝ // 0 < x}) • z) := by
  rw [ModularForm.slash_def]
  simp only [← gTwo_smul]
  have hden : UpperHalfPlane.denom gTwo (z : ℂ) = 1 := by simp [UpperHalfPlane.denom]
  rw [hden, one_zpow, mul_one, det_gTwo]
  have : (UpperHalfPlane.σ gTwo) (f (gTwo • z)) = f (gTwo • z) := by
    rw [UpperHalfPlane.σ, if_pos (show (0:ℝ) < ↑(Matrix.GeneralLinearGroup.det gTwo) by rw [det_gTwo]; norm_num)]
    rfl
  rw [this, mul_comm]
  norm_num

end ModularForm.LevelTwoDegeneracy
p2m_reactivate "P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.ModularForm P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.ModularForm.LevelTwoDegeneracy"
p2m_reactivate "P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.ModularForm"

end
p2m_reactivate "P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.ModularForm P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.ModularForm.LevelTwoDegeneracy"

open ModularForm.LevelTwoDegeneracy in
theorem solution {k : ℤ} (f : ModularForm 𝒮ℒ k) :
    ∃ g : ModularForm (CongruenceSubgroup.Gamma0 4) k,
      ∀ z : UpperHalfPlane, g z = f ((⟨2, two_pos⟩ : {x : ℝ // 0 < x}) • z) := by
  have h2k : ((2 : ℂ) ^ (k - 1)) ≠ 0 := zpow_ne_zero _ two_ne_zero
  refine ⟨((2 : ℂ) ^ (k - 1))⁻¹ • restrict Gamma0_four_le (ModularForm.translate f gTwo), fun z => ?_⟩
  rw [ModularForm.IsGLPos.smul_apply, coe_restrict, ModularForm.coe_translate, slash_gTwo_apply,
    smul_eq_mul, ← mul_assoc, inv_mul_cancel₀ h2k, one_mul]

end S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul
end P2MW

-- merged from Theorems/Thm_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.lean
section
set_option autoImplicit false

open scoped MatrixGroups

theorem ModularForm.exists_gamma0_four_apply_eq_apply_two_smul {k : ℤ} (f : ModularForm 𝒮ℒ k) :
    ∃ g : ModularForm (CongruenceSubgroup.Gamma0 4) k,
      ∀ z : UpperHalfPlane, g z = f ((⟨2, two_pos⟩ : {x : ℝ // 0 < x}) • z) := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_exists_gamma0_four_apply_eq_apply_two_smul.solution

end
