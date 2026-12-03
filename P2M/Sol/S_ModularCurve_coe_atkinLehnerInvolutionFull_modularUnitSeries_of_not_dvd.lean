import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.FieldTheory.Relrank
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Cyclotomic.Gal
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.ModularForms.NormTrace
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_ModularUnit
import Definitions.Def_ModularCurve_AtkinLehner
import Definitions.Def_ModularCurve_AtkinLehnerPartial
import Theorems.Thm_ModularCurve_exists_isAtkinLehnerAutFull_of_prime_of_not_dvd
import Theorems.Thm_ModularCurve_isFrickeAutFull_frickeInvolutionFull_prime
import Theorems.Thm_ModularCurve_coe_frickeInvolutionFull_modularUnitSeries
import Theorems.Thm_ModularCurve_modularUnitSeries_mem_modularFunctionFieldFull
namespace P2MW.S_ModularCurve_coe_atkinLehnerInvolutionFull_modularUnitSeries_of_not_dvd
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option linter.unusedSectionVars false
set_option autoImplicit false

noncomputable section

open ModularCurve IntermediateField AlgebraicCurve

namespace LigozatUnitAL

variable (N p : ℕ) [NeZero N] [Fact p.Prime]

def incl : modularFunctionFieldFull p →+* modularFunctionFieldFull (N * p) where
  toFun x := ⟨x.1, full_degeneracy_le (dvd_mul_left p N) x.2⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

theorem incl_apply (x : modularFunctionFieldFull p) :
    incl N p x = ⟨x.1, full_degeneracy_le (dvd_mul_left p N) x.2⟩ := rfl

theorem coe_incl (x : modularFunctionFieldFull p) :
    ((incl N p x : modularFunctionFieldFull (N * p)) : LaurentSeries ℚ) = (x : LaurentSeries ℚ) := by
  rw [incl_apply]

theorem atkinLehner_comp_incl (hpN : ¬ p ∣ N) :
    (((atkinLehnerInvolutionFull N p : _ →+* _).comp (incl N p)).toRatAlgHom :
        modularFunctionFieldFull p →ₐ[ℚ] modularFunctionFieldFull (N * p))
      = ((incl N p).comp (frickeInvolutionFull p : _ →+* _)).toRatAlgHom := by
  have hσ : IsAtkinLehnerAutFull N p (atkinLehnerInvolutionFull N p) :=
    isAtkinLehnerAutFull_atkinLehnerInvolutionFull N p
      (ModularCurve.exists_isAtkinLehnerAutFull_of_prime_of_not_dvd N p Fact.out hpN)
  have hτ : IsFrickeAutFull p (frickeInvolutionFull p) :=
    ModularCurve.isFrickeAutFull_frickeInvolutionFull_prime p
  obtain ⟨h1, h2⟩ := hσ 1 inferInstance (one_dvd N)
  have hτ1 := hτ 1 p (one_mul p) inferInstance inferInstance
  have hτ2 := hτ p 1 (mul_one p) inferInstance inferInstance
  refine ModularCurve.modularFunctionFieldFull_algHom_ext fun d hd0 hd => ?_
  rw [RingHom.toRatAlgHom_apply, RingHom.toRatAlgHom_apply, RingHom.comp_apply, RingHom.comp_apply,
    RingHom.coe_coe, RingHom.coe_coe]
  apply Subtype.ext
  rw [coe_incl]
  rcases (Nat.dvd_prime Fact.out).mp hd with rfl | rfl
  ·
    have hel : incl N p (⟨qExpand ℚ 1 jq, jqd_mem_full p hd⟩ : modularFunctionFieldFull p) =
        ⟨qExpand ℚ 1 jq, jqd_mem_full (N * p) (Dvd.dvd.mul_right (one_dvd N) p)⟩ := by
      rw [incl_apply]
    rw [hel, h1, hτ1]
    exact qExpand_congr (one_mul p) jq
  ·
    have hel : incl N d (⟨qExpand ℚ d jq, jqd_mem_full d hd⟩ : modularFunctionFieldFull d) =
        ⟨qExpand ℚ (1 * d) jq, jqd_mem_full (N * d) (Nat.mul_dvd_mul_right (one_dvd N) d)⟩ := by
      rw [incl_apply]; exact Subtype.ext (qExpand_congr (one_mul d).symm jq)
    rw [hel, h2, hτ2]

theorem coe_atkinLehnerInvolutionFull_modularUnitSeries (hpN : ¬ p ∣ N)
    (hmem : modularUnitSeries p ∈ modularFunctionFieldFull (N * p)) :
    ((atkinLehnerInvolutionFull N p ⟨modularUnitSeries p, hmem⟩ :
        modularFunctionFieldFull (N * p)) : LaurentSeries ℚ) =
      (p : ℚ) ^ 12 • (modularUnitSeries p)⁻¹ := by
  have hu : modularUnitSeries p ∈ modularFunctionFieldFull p :=
    ModularCurve.modularUnitSeries_mem_modularFunctionFieldFull p
  have key := AlgHom.congr_fun (atkinLehner_comp_incl N p hpN) ⟨modularUnitSeries p, hu⟩
  rw [RingHom.toRatAlgHom_apply, RingHom.toRatAlgHom_apply, RingHom.comp_apply, RingHom.comp_apply,
    RingHom.coe_coe, RingHom.coe_coe] at key
  have hel : incl N p (⟨modularUnitSeries p, hu⟩ : modularFunctionFieldFull p) =
      (⟨modularUnitSeries p, hmem⟩ : modularFunctionFieldFull (N * p)) := by rw [incl_apply]
  rw [hel] at key
  rw [key, coe_incl, ModularCurve.coe_frickeInvolutionFull_modularUnitSeries p hu]

end LigozatUnitAL

end

theorem solution
    (N p : ℕ) [NeZero N] [Fact p.Prime] (hpN : ¬ p ∣ N)
    (hmem : ModularCurve.modularUnitSeries p ∈ ModularCurve.modularFunctionFieldFull (N * p)) :
    ((ModularCurve.atkinLehnerInvolutionFull N p ⟨ModularCurve.modularUnitSeries p, hmem⟩ :
        ModularCurve.modularFunctionFieldFull (N * p)) : LaurentSeries ℚ) =
      (p : ℚ) ^ 12 • (ModularCurve.modularUnitSeries p)⁻¹ :=
  LigozatUnitAL.coe_atkinLehnerInvolutionFull_modularUnitSeries N p hpN hmem
