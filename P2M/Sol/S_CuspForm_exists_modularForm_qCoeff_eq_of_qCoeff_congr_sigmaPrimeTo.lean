import Definitions.Def_ModularCurve_EisensteinTwoCoeff
import Mathlib.Algebra.Order.AddTorsor
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Squarefree
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.GradedRing
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Definitions.Def_FLTPrelim_Modularity
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.EisensteinSeries.E2.MDifferentiable
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Theorems.Thm_ModularCurve_exists_modularForm_qCoeff_eq_eisensteinTwoCoeff
namespace P2MW.S_CuspForm_exists_modularForm_qCoeff_eq_of_qCoeff_congr_sigmaPrimeTo
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL
set_option autoImplicit false
open ModularCurve

p2m_open_scoped "CuspForm" in
private theorem CuspForm.exists_modularForm_qCoeff_eq_of_qCoeff_congr_sigmaPrimeTo (p m : ℕ) [Fact p.Prime] (f : CuspForm (CongruenceSubgroup.Gamma0 p) 2) (af : ℕ → ℤ) (haf : ∀ n : ℕ, (af n : ℂ) = ModularFormClass.qCoeff f n) (hcongr : ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af n - (sigmaPrimeTo p n : ℤ) * af 1) : ∃ (F : ModularForm (CongruenceSubgroup.Gamma0 p) 2) (aF : ℕ → ℤ), (∀ n : ℕ, (aF n : ℂ) = ModularFormClass.qCoeff F n) ∧ aF 0 = af 1 * ((p : ℤ) - 1) ∧ ∀ n : ℕ, n ≠ 0 → ((24 * m : ℕ) : ℤ) ∣ aF n := by
  obtain ⟨EE, hEE⟩ := ModularCurve.exists_modularForm_qCoeff_eq_eisensteinTwoCoeff p
  have hΓ : (1 : ℝ) ∈ (CongruenceSubgroup.Gamma0 p :
      Subgroup (Matrix.GeneralLinearGroup (Fin 2) ℝ)).strictPeriods := by
    rw [CongruenceSubgroup.strictPeriods_Gamma0]
    exact AddSubgroup.mem_zmultiples 1
  have haf0 : af 0 = 0 := by
    have h0 : ModularFormClass.qCoeff f 0 = 0 :=
      CuspFormClass.qExpansion_coeff_zero f one_pos hΓ
    have h1 := haf 0
    rw [h0] at h1
    exact_mod_cast h1
  have hq : ∀ n : ℕ,
      ModularFormClass.qCoeff
        ((af 1 : ℂ) • EE - (24 : ℂ) • (f : ModularForm (CongruenceSubgroup.Gamma0 p) 2)) n
      = (af 1 : ℂ) * ModularFormClass.qCoeff EE n - 24 * ModularFormClass.qCoeff f n := by
    intro n
    have hA : AnalyticAt ℂ
        (UpperHalfPlane.cuspFunction 1 ((af 1 : ℂ) • (EE : UpperHalfPlane → ℂ))) 0 :=
      ModularFormClass.analyticAt_cuspFunction_zero ((af 1 : ℂ) • EE) one_pos hΓ
    have hB : AnalyticAt ℂ
        (UpperHalfPlane.cuspFunction 1 ((24 : ℂ) • (f : UpperHalfPlane → ℂ))) 0 :=
      ModularFormClass.analyticAt_cuspFunction_zero
        ((24 : ℂ) • (f : ModularForm (CongruenceSubgroup.Gamma0 p) 2)) one_pos hΓ
    have hE0 : AnalyticAt ℂ (UpperHalfPlane.cuspFunction 1 (EE : UpperHalfPlane → ℂ)) 0 :=
      ModularFormClass.analyticAt_cuspFunction_zero EE one_pos hΓ
    have hf0 : AnalyticAt ℂ (UpperHalfPlane.cuspFunction 1 (f : UpperHalfPlane → ℂ)) 0 :=
      ModularFormClass.analyticAt_cuspFunction_zero f one_pos hΓ
    simp only [ModularFormClass.qCoeff, ModularFormClass.coe_modularForm]
    rw [UpperHalfPlane.qExpansion_sub hA hB,
      UpperHalfPlane.qExpansion_smul hE0 (af 1 : ℂ),
      UpperHalfPlane.qExpansion_smul hf0 (24 : ℂ)]
    simp [smul_eq_mul]
  refine ⟨(af 1 : ℂ) • EE - (24 : ℂ) • (f : ModularForm (CongruenceSubgroup.Gamma0 p) 2),
    fun n => af 1 * eisensteinTwoCoeff p n - 24 * af n, fun n => ?_, ?_, fun n hn => ?_⟩
  · show ((af 1 * eisensteinTwoCoeff p n - 24 * af n : ℤ) : ℂ) =
      ModularFormClass.qCoeff
        ((af 1 : ℂ) • EE - (24 : ℂ) • (f : ModularForm (CongruenceSubgroup.Gamma0 p) 2)) n
    rw [hq n, hEE n, ← haf n]
    push_cast
    ring
  · show af 1 * eisensteinTwoCoeff p 0 - 24 * af 0 = af 1 * ((p : ℤ) - 1)
    rw [eisensteinTwoCoeff_zero, haf0]
    ring
  · show ((24 * m : ℕ) : ℤ) ∣ af 1 * eisensteinTwoCoeff p n - 24 * af n
    obtain ⟨c, hc⟩ := hcongr n hn
    refine ⟨-c, ?_⟩
    rw [eisensteinTwoCoeff_of_ne_zero p hn]
    push_cast
    linear_combination (-24 : ℤ) * hc

theorem solution (p m : ℕ) [Fact p.Prime] (f : CuspForm (CongruenceSubgroup.Gamma0 p) 2) (af : ℕ → ℤ) (haf : ∀ n : ℕ, (af n : ℂ) = ModularFormClass.qCoeff f n) (hcongr : ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af n - (sigmaPrimeTo p n : ℤ) * af 1) : ∃ (F : ModularForm (CongruenceSubgroup.Gamma0 p) 2) (aF : ℕ → ℤ), (∀ n : ℕ, (aF n : ℂ) = ModularFormClass.qCoeff F n) ∧ aF 0 = af 1 * ((p : ℤ) - 1) ∧ ∀ n : ℕ, n ≠ 0 → ((24 * m : ℕ) : ℤ) ∣ aF n :=
  CuspForm.exists_modularForm_qCoeff_eq_of_qCoeff_congr_sigmaPrimeTo p m f af haf hcongr
