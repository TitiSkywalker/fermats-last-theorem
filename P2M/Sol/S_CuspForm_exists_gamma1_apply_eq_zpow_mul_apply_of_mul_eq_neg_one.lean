import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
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
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.NumberTheory.Padics.PadicNumbers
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

namespace P2MW.S_CuspForm_exists_gamma1_apply_eq_zpow_mul_apply_of_mul_eq_neg_one

set_option autoImplicit false

open CongruenceSubgroup UpperHalfPlane
open scoped MatrixGroups ModularForm

namespace FrickeGamma1

open ConjAct Pointwise

local notation "Γ₁ℝ" M => ((Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

variable (M : ℕ) [NeZero M]

noncomputable def frickeGL : GL (Fin 2) ℝ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![(0 : ℝ), -1; (M : ℝ), 0]
    (by rw [Matrix.det_fin_two_of]; simp [NeZero.ne M])

@[scoped simp] theorem val_frickeGL :
    ((frickeGL M : GL (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) = !![(0 : ℝ), -1; (M : ℝ), 0] := rfl

theorem det_frickeGL : ((frickeGL M).det : ℝ) = M := by
  rw [Matrix.GeneralLinearGroup.val_det_apply, val_frickeGL, Matrix.det_fin_two_of]; ring

theorem det_frickeGL_pos : 0 < ((frickeGL M).det : ℝ) := by
  rw [det_frickeGL]; exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M)

variable {M}

def frickeConj (γ : SL(2, ℤ)) (hγ : (M : ℤ) ∣ γ 1 0) : SL(2, ℤ) :=
  ⟨!![γ 1 1, -(γ 1 0 / M); -(M * γ 0 1), γ 0 0], by
    rw [Matrix.det_fin_two_of]
    have h1 := Matrix.det_fin_two γ.1
    rw [γ.2] at h1
    obtain ⟨c', hc'⟩ := hγ
    have hM : (M : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne M
    rw [hc', Int.mul_ediv_cancel_left _ hM]
    rw [hc'] at h1
    linear_combination (-1 : ℤ) * h1⟩

theorem frickeConj_mem_Gamma1 {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma1 M) :
    ∃ hd : (M : ℤ) ∣ γ 1 0, frickeConj γ hd ∈ Gamma1 M := by
  rw [Gamma1_mem] at hγ
  obtain ⟨ha, hd, hc⟩ := hγ
  have hdvd : (M : ℤ) ∣ γ 1 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ M).1 hc
  refine ⟨hdvd, ?_⟩
  rw [Gamma1_mem]
  refine ⟨?_, ?_, ?_⟩
  · show (((γ 1 1 : ℤ)) : ZMod M) = 1; exact hd
  · show (((γ 0 0 : ℤ)) : ZMod M) = 1; exact ha
  · show (((-(M * γ 0 1) : ℤ)) : ZMod M) = 0
    rw [Int.cast_neg, Int.cast_mul, Int.cast_natCast, ZMod.natCast_self, zero_mul, neg_zero]

theorem coe_frickeConj (γ : SL(2, ℤ)) (c' : ℤ) (hc' : γ 1 0 = M * c') :
    ((frickeConj γ ⟨c', hc'⟩ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![γ 1 1, -c'; -(M * γ 0 1), γ 0 0] := by
  have hM : (M : ℤ) ≠ 0 := by exact_mod_cast NeZero.ne M
  have hq : γ 1 0 / M = c' := by rw [hc', Int.mul_ediv_cancel_left _ hM]
  simp [frickeConj, hq]

theorem frickeGL_mul_coe (γ : SL(2, ℤ)) (hγ : (M : ℤ) ∣ γ 1 0) :
    frickeGL M * (γ : GL (Fin 2) ℝ) = ((frickeConj γ hγ : SL(2, ℤ)) : GL (Fin 2) ℝ) * frickeGL M := by
  obtain ⟨c', hc'⟩ := hγ
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.coe_GL_coe_matrix,
      coe_frickeConj γ c' hc', hc'] <;> ring

theorem coe_mul_frickeGL (γ : SL(2, ℤ)) (hγ : (M : ℤ) ∣ γ 1 0) :
    (γ : GL (Fin 2) ℝ) * frickeGL M = frickeGL M * ((frickeConj γ hγ : SL(2, ℤ)) : GL (Fin 2) ℝ) := by
  obtain ⟨c', hc'⟩ := hγ
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.coe_GL_coe_matrix,
      coe_frickeConj γ c' hc', hc'] <;> ring

variable {M : ℕ} [NeZero M]

omit [NeZero M] in
theorem mem_map_Gamma1_iff (x : GL (Fin 2) ℝ) :
    x ∈ (Γ₁ℝ M) ↔ ∃ γ : SL(2, ℤ), γ ∈ Gamma1 M ∧ (γ : GL (Fin 2) ℝ) = x :=
  Subgroup.mem_map

theorem frickeGL_mul_mul_inv_mem {x : GL (Fin 2) ℝ} (hx : x ∈ (Γ₁ℝ M)) :
    frickeGL M * x * (frickeGL M)⁻¹ ∈ (Γ₁ℝ M) := by
  obtain ⟨γ, hγ, rfl⟩ := (mem_map_Gamma1_iff x).1 hx
  obtain ⟨hd, hmem⟩ := frickeConj_mem_Gamma1 hγ
  rw [frickeGL_mul_coe γ hd, mul_inv_cancel_right]
  exact (mem_map_Gamma1_iff _).2 ⟨_, hmem, rfl⟩

theorem frickeGL_inv_mul_mul_mem {x : GL (Fin 2) ℝ} (hx : x ∈ (Γ₁ℝ M)) :
    (frickeGL M)⁻¹ * x * frickeGL M ∈ (Γ₁ℝ M) := by
  obtain ⟨γ, hγ, rfl⟩ := (mem_map_Gamma1_iff x).1 hx
  obtain ⟨hd, hmem⟩ := frickeConj_mem_Gamma1 hγ
  rw [mul_assoc, coe_mul_frickeGL γ hd, ← mul_assoc, inv_mul_cancel, one_mul]
  exact (mem_map_Gamma1_iff _).2 ⟨_, hmem, rfl⟩

theorem toConjAct_frickeGL_inv_smul :
    toConjAct (frickeGL M)⁻¹ • (Γ₁ℝ M) = (Γ₁ℝ M) := by
  ext x
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← map_inv, inv_inv, ConjAct.toConjAct_smul]
  constructor
  · intro h
    have := frickeGL_inv_mul_mul_mem h
    rwa [← mul_assoc, ← mul_assoc, inv_mul_cancel, one_mul, inv_mul_cancel_right] at this
  · exact frickeGL_mul_mul_inv_mem

theorem coe_frickeGL_smul (τ : ℍ) : (↑(frickeGL M • τ) : ℂ) = -1 / ((M : ℂ) * (τ : ℂ)) := by
  rw [UpperHalfPlane.coe_smul_of_det_pos (det_frickeGL_pos M)]
  simp [UpperHalfPlane.num, UpperHalfPlane.denom]

theorem denom_frickeGL (τ : ℍ) : UpperHalfPlane.denom (frickeGL M) τ = (M : ℂ) * (τ : ℂ) := by
  simp [UpperHalfPlane.denom]

theorem slash_frickeGL_apply (f : ℍ → ℂ) (k : ℤ) (τ : ℍ) :
    (f ∣[k] frickeGL M) τ = (M : ℂ)⁻¹ * (τ : ℂ) ^ (-k) * f (frickeGL M • τ) := by
  rw [ModularForm.slash_apply, UpperHalfPlane.σ, if_pos (det_frickeGL_pos M), det_frickeGL,
    denom_frickeGL]
  have hM : (M : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne M
  have hτ : (τ : ℂ) ≠ 0 := UpperHalfPlane.ne_zero τ
  rw [ContinuousAlgEquiv.refl_apply,
    abs_of_pos (by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M) : (0 : ℝ) < M),
    Complex.ofReal_natCast, mul_zpow, zpow_neg (M : ℂ) k, zpow_sub_one₀ hM]
  field_simp

noncomputable def frickeForm {k : ℤ} (g : CuspForm (Γ₁ℝ M) k) : CuspForm (Γ₁ℝ M) k :=
  ((M : ℝ) • CuspForm.translate g (frickeGL M)).copy
    (fun τ => (τ : ℂ) ^ (-k) * g (frickeGL M • τ))
    (by
      funext τ
      rw [CuspForm.coe_smul, Pi.smul_apply, CuspForm.translate]
      show _ = (M : ℝ) • ((⇑g ∣[k] frickeGL M) τ)
      rw [slash_frickeGL_apply, Complex.real_smul, Complex.ofReal_natCast]
      have hM : (M : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne M
      field_simp)
    (toConjAct_frickeGL_inv_smul).symm

theorem frickeForm_apply {k : ℤ} (g : CuspForm (Γ₁ℝ M) k) (τ : ℍ) :
    frickeForm g τ = (τ : ℂ) ^ (-k) * g (frickeGL M • τ) := rfl

theorem eq_frickeGL_smul {τ τ' : ℍ} (h : (τ' : ℂ) * ((M : ℂ) * (τ : ℂ)) = -1) :
    τ' = frickeGL M • τ := by
  apply UpperHalfPlane.ext
  rw [coe_frickeGL_smul]
  have hM : (M : ℂ) ≠ 0 := by exact_mod_cast NeZero.ne M
  have hτ : (τ : ℂ) ≠ 0 := UpperHalfPlane.ne_zero τ
  field_simp
  linear_combination h

theorem apply_eq_zpow_mul_frickeForm {k : ℤ} (g : CuspForm (Γ₁ℝ M) k) {τ τ' : ℍ}
    (h : (τ' : ℂ) * ((M : ℂ) * (τ : ℂ)) = -1) :
    g τ' = (τ : ℂ) ^ k * frickeForm g τ := by
  rw [frickeForm_apply, eq_frickeGL_smul h, ← mul_assoc, ← zpow_add₀ (UpperHalfPlane.ne_zero τ),
    add_neg_cancel, zpow_zero, one_mul]

end FrickeGamma1
p2m_reactivate "P2MW.S_CuspForm_exists_gamma1_apply_eq_zpow_mul_apply_of_mul_eq_neg_one.FrickeGamma1"

theorem solution
    (M : ℕ) [NeZero M] (k : ℤ) (g : CuspForm (Gamma1 M) k) :
    ∃ h : CuspForm (Gamma1 M) k,
      ∀ τ τ' : UpperHalfPlane, (τ' : ℂ) * ((M : ℂ) * (τ : ℂ)) = -1 →
        g τ' = (τ : ℂ) ^ k * h τ :=
  ⟨FrickeGamma1.frickeForm g, fun _ _ h => FrickeGamma1.apply_eq_zpow_mul_frickeForm g h⟩

end S_CuspForm_exists_gamma1_apply_eq_zpow_mul_apply_of_mul_eq_neg_one
end P2MW

-- merged from Theorems/Thm_CuspForm_exists_gamma1_apply_eq_zpow_mul_apply_of_mul_eq_neg_one.lean
section
set_option autoImplicit false

open CongruenceSubgroup
open scoped MatrixGroups

theorem CuspForm.exists_gamma1_apply_eq_zpow_mul_apply_of_mul_eq_neg_one
    (M : ℕ) [NeZero M] (k : ℤ) (g : CuspForm (Gamma1 M) k) :
    ∃ h : CuspForm (Gamma1 M) k,
      ∀ τ τ' : UpperHalfPlane, (τ' : ℂ) * ((M : ℂ) * (τ : ℂ)) = -1 →
        g τ' = (τ : ℂ) ^ k * h τ := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_exists_gamma1_apply_eq_zpow_mul_apply_of_mul_eq_neg_one.solution

end
