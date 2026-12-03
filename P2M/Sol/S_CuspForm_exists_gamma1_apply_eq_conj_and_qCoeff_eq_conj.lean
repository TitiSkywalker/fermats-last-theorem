import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Seq.Defs
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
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
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Seq.Computation
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.NumberTheory.ModularForms.QExpansion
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
import Definitions.Def_FLTPrelim_Modularity
import P2M.Util
namespace P2MW.S_CuspForm_exists_gamma1_apply_eq_conj_and_qCoeff_eq_conj

set_option autoImplicit false

open CongruenceSubgroup UpperHalfPlane
open scoped MatrixGroups ModularForm ComplexConjugate

namespace ConjFormGamma1

def conjNeg (γ : SL(2, ℤ)) : SL(2, ℤ) :=
  ⟨!![γ 0 0, -γ 0 1; -γ 1 0, γ 1 1], by
    rw [Matrix.det_fin_two_of]
    have := Matrix.det_fin_two γ.1
    rw [γ.2] at this
    linear_combination (-1 : ℤ) * this⟩

@[scoped simp] theorem conjNeg_apply_00 (γ : SL(2, ℤ)) : (conjNeg γ) 0 0 = γ 0 0 := rfl
@[scoped simp] theorem conjNeg_apply_01 (γ : SL(2, ℤ)) : (conjNeg γ) 0 1 = -γ 0 1 := rfl
@[scoped simp] theorem conjNeg_apply_10 (γ : SL(2, ℤ)) : (conjNeg γ) 1 0 = -γ 1 0 := rfl
@[scoped simp] theorem conjNeg_apply_11 (γ : SL(2, ℤ)) : (conjNeg γ) 1 1 = γ 1 1 := rfl

theorem conjNeg_mem_Gamma1_iff (M : ℕ) (γ : SL(2, ℤ)) :
    conjNeg γ ∈ Gamma1 M ↔ γ ∈ Gamma1 M := by
  simp only [Gamma1_mem, conjNeg_apply_00, conjNeg_apply_11, conjNeg_apply_10, Int.cast_neg,
    neg_eq_zero]

theorem J_mul_coe_mul_J (γ : SL(2, ℤ)) :
    J * (γ : GL (Fin 2) ℝ) * J = ((conjNeg γ : SL(2, ℤ)) : GL (Fin 2) ℝ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [J, Matrix.mul_apply, Fin.sum_univ_two, conjNeg, Matrix.vecMul, dotProduct,
      Matrix.SpecialLinearGroup.coe_GL_coe_matrix]

open ConjAct Pointwise

local notation "Γ₁ℝ" M => ((Gamma1 M : Subgroup SL(2, ℤ)) : Subgroup (GL (Fin 2) ℝ))

theorem J_inv : (J : GL (Fin 2) ℝ)⁻¹ = J := by
  rw [inv_eq_iff_mul_eq_one, ← sq, J_sq]

theorem mem_map_Gamma1_iff (M : ℕ) (x : GL (Fin 2) ℝ) :
    x ∈ (Γ₁ℝ M) ↔ ∃ γ : SL(2, ℤ), γ ∈ Gamma1 M ∧ (γ : GL (Fin 2) ℝ) = x :=
  Subgroup.mem_map

theorem J_mul_mul_J_mem (M : ℕ) {x : GL (Fin 2) ℝ} (hx : x ∈ (Γ₁ℝ M)) : J * x * J ∈ (Γ₁ℝ M) := by
  obtain ⟨γ, hγ, rfl⟩ := (mem_map_Gamma1_iff M x).1 hx
  rw [J_mul_coe_mul_J]
  exact (mem_map_Gamma1_iff M _).2 ⟨conjNeg γ, (conjNeg_mem_Gamma1_iff M γ).2 hγ, rfl⟩

theorem toConjAct_J_inv_smul (M : ℕ) : toConjAct (J : GL (Fin 2) ℝ)⁻¹ • (Γ₁ℝ M) = (Γ₁ℝ M) := by
  ext x
  rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem, ← map_inv, inv_inv, ConjAct.toConjAct_smul,
    J_inv]
  constructor
  · intro h
    have := J_mul_mul_J_mem M h
    rwa [← mul_assoc, ← mul_assoc, ← sq, J_sq, one_mul, mul_assoc, ← sq, J_sq, mul_one] at this
  · exact J_mul_mul_J_mem M

theorem slash_J_apply (f : ℍ → ℂ) (k : ℤ) (τ : ℍ) :
    (f ∣[k] J) τ = conj (f (ofComplex (-conj (τ : ℂ)))) := by
  simp [ModularForm.slash_def, J_smul]

noncomputable def conjForm {M : ℕ} {k : ℤ} (g : CuspForm (Γ₁ℝ M) k) : CuspForm (Γ₁ℝ M) k :=
  (CuspForm.translate g J).copy (fun τ => conj (g (ofComplex (-conj (τ : ℂ)))))
    (by funext τ; rw [CuspForm.translate]; exact (slash_J_apply g k τ).symm)
    (toConjAct_J_inv_smul M).symm

theorem conjForm_apply {M : ℕ} {k : ℤ} (g : CuspForm (Γ₁ℝ M) k) (τ : ℍ) :
    conjForm g τ = conj (g (ofComplex (-conj (τ : ℂ)))) := rfl

theorem one_mem_strictPeriods (M : ℕ) : (1 : ℝ) ∈ (Γ₁ℝ M).strictPeriods := by
  rw [CongruenceSubgroup.strictPeriods_Gamma1]
  exact AddSubgroup.mem_zmultiples _

theorem conj_qParam_J_smul (τ : ℍ) :
    conj (Function.Periodic.qParam 1 (↑(J • τ) : ℂ)) = Function.Periodic.qParam 1 (τ : ℂ) := by
  rw [Function.Periodic.qParam, Function.Periodic.qParam, ← Complex.exp_conj, coe_J_smul]
  congr 1
  simp only [map_mul, map_ofNat, Complex.conj_ofReal, Complex.conj_I, map_neg,
    Complex.conj_conj, Complex.ofReal_one, div_one]
  ring

theorem qCoeff_conjForm {M : ℕ} {k : ℤ} (g : CuspForm (Γ₁ℝ M) k) (n : ℕ) :
    ModularFormClass.qCoeff (conjForm g) n = conj (ModularFormClass.qCoeff g n) := by
  have hbdd : IsBoundedAtImInfty (g : ℍ → ℂ) := by
    haveI : Fact (IsCusp OnePoint.infty (Γ₁ℝ M)) :=
      ⟨(Γ₁ℝ M).isCusp_of_mem_strictPeriods one_pos (one_mem_strictPeriods M)⟩
    exact ModularFormClass.bdd_at_infty g
  have hsum : ∀ τ : ℍ, HasSum (fun m : ℕ => conj ((qExpansion 1 g).coeff m) •
      Function.Periodic.qParam 1 (τ : ℂ) ^ m) (conjForm g τ) := by
    intro τ
    have h := UpperHalfPlane.hasSum_qExpansion one_pos
      (SlashInvariantFormClass.periodic_comp_ofComplex g (one_mem_strictPeriods M))
      (CuspForm.holo' g) hbdd (J • τ)
    have h' := h.map (starRingEnd ℂ) Complex.continuous_conj
    rw [conjForm_apply, ← J_smul]
    convert h' using 1
    funext m
    simp only [Function.comp_apply, smul_eq_mul, map_mul, map_pow, conj_qParam_J_smul]
  symm
  exact ModularFormClass.qExpansion_coeff_unique one_pos (one_mem_strictPeriods M)
    (f := conjForm g) hsum n

end ConjFormGamma1
p2m_reactivate "P2MW.S_CuspForm_exists_gamma1_apply_eq_conj_and_qCoeff_eq_conj.ConjFormGamma1"

open scoped MatrixGroups in
theorem solution
    (M : ℕ) (k : ℤ) (g : CuspForm (Gamma1 M) k) :
    ∃ g' : CuspForm (Gamma1 M) k,
      (∀ τ τ' : UpperHalfPlane, (τ' : ℂ) = -(starRingEnd ℂ (τ : ℂ)) →
        g' τ = starRingEnd ℂ (g τ')) ∧
      ∀ n : ℕ, ModularFormClass.qCoeff g' n = starRingEnd ℂ (ModularFormClass.qCoeff g n) := by
  refine ⟨ConjFormGamma1.conjForm g, fun τ τ' h => ?_, ConjFormGamma1.qCoeff_conjForm g⟩
  rw [ConjFormGamma1.conjForm_apply]
  congr 2
  apply UpperHalfPlane.ext
  rw [h, UpperHalfPlane.ofComplex_apply_of_im_pos]
  simpa using τ.im_pos
