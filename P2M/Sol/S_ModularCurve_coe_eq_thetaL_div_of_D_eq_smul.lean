import Definitions.Def_ModularCurve_LaurentCoeff
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Theorems.Thm_ModularCurve_coeff_jqModC_neg_one
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import P2M.Sol.S_ModularCurve_coeff_jqModC_neg_one
import Definitions.Def_ModularCurve_QExpansionDiff
namespace P2MW.S_ModularCurve_coe_eq_thetaL_div_of_D_eq_smul
set_option autoImplicit false
noncomputable section
namespace ModularCurve
p2m_export "ModularCurve" "jqModC jqNModC qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_single algebraMap_laurentSeries_eq_single coeff_jqModC_neg_one thetaL thetaL_apply"
p2m_open "ModularCurve"

section Theta

variable (K : Type*) [Field K]

def thetaCoeff (x : LaurentSeries K) : LaurentSeries K where
  coeff n := (n : K) * x.coeff n
  isPWO_support' := x.isPWO_support.mono fun n hn h => hn (by simp [h])

variable {K}

@[scoped simp] theorem coeff_thetaCoeff (x : LaurentSeries K) (n : ℤ) : (thetaCoeff K x).coeff n = (n : K) * x.coeff n :=
  rfl

theorem support_thetaCoeff_subset (x : LaurentSeries K) : (thetaCoeff K x).support ⊆ x.support :=
  fun n hn h => hn (by simp [h])

theorem thetaCoeff_add (x y : LaurentSeries K) : thetaCoeff K (x + y) = thetaCoeff K x + thetaCoeff K y := by
  ext n
  simp [mul_add]

theorem thetaCoeff_single_zero_mul (c : K) (x : LaurentSeries K) :
    thetaCoeff K (HahnSeries.single 0 c * x) = HahnSeries.single 0 c * thetaCoeff K x := by
  ext n
  simp only [coeff_thetaCoeff, HahnSeries.coeff_single_zero_mul]
  ring

theorem thetaCoeff_algebraMap (c : K) : thetaCoeff K (algebraMap K (LaurentSeries K) c) = 0 := by
  ext n
  rw [algebraMap_laurentSeries_eq_single, coeff_thetaCoeff, HahnSeries.coeff_single, HahnSeries.coeff_zero]
  split_ifs with h
  · subst h; simp
  · rw [mul_zero]

theorem thetaCoeff_mul (x y : LaurentSeries K) :
    thetaCoeff K (x * y) = x * thetaCoeff K y + y * thetaCoeff K x := by
  ext n
  rw [HahnSeries.coeff_add, coeff_thetaCoeff, HahnSeries.coeff_mul,
    HahnSeries.coeff_mul_right' y.isPWO_support (support_thetaCoeff_subset y), mul_comm y (thetaCoeff K x),
    HahnSeries.coeff_mul_left' x.isPWO_support (support_thetaCoeff_subset x), Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun ij hij => ?_)
  obtain ⟨-, -, hsum⟩ := Finset.mem_antidiagonal.mp hij
  rw [coeff_thetaCoeff, coeff_thetaCoeff, ← hsum, Int.cast_add]
  ring

variable (K)

scoped instance isScalarTower_intermediateField_laurentSeries (F : IntermediateField K (LaurentSeries K)) :
    IsScalarTower K F (LaurentSeries K) :=
  ⟨fun c f x => by
    rw [IntermediateField.smul_def, IntermediateField.smul_def, IntermediateField.coe_smul, smul_eq_mul,
      smul_eq_mul, Algebra.smul_def, algebraMap_laurentSeries_eq_single, ← HahnSeries.single_zero_mul_eq_smul,
      mul_assoc]⟩

def thetaDerivation (F : IntermediateField K (LaurentSeries K)) : Derivation K F (LaurentSeries K) where
  toFun f := thetaCoeff K (f : LaurentSeries K)
  map_add' f g := by
    rw [IntermediateField.coe_add, thetaCoeff_add]
  map_smul' c f := by
    rw [RingHom.id_apply, IntermediateField.coe_smul, Algebra.smul_def,
      algebraMap_laurentSeries_eq_single, thetaCoeff_single_zero_mul, HahnSeries.single_zero_mul_eq_smul]
  map_one_eq_zero' := by
    change thetaCoeff K ((1 : F) : LaurentSeries K) = 0
    rw [IntermediateField.coe_one, ← map_one (algebraMap K (LaurentSeries K)), thetaCoeff_algebraMap]
  leibniz' f g := by
    change thetaCoeff K ((f * g : F) : LaurentSeries K) =
      f • thetaCoeff K (g : LaurentSeries K) + g • thetaCoeff K (f : LaurentSeries K)
    rw [IntermediateField.coe_mul, thetaCoeff_mul, IntermediateField.smul_def, IntermediateField.smul_def,
      smul_eq_mul, smul_eq_mul]

theorem thetaDerivation_apply (F : IntermediateField K (LaurentSeries K)) (f : F) :
    thetaDerivation K F f = thetaCoeff K (f : LaurentSeries K) := rfl

end Theta

section ChainRule

variable (K : Type*) [Field K] (N : ℕ) [NeZero N]

end ChainRule

section Identification

variable (K : Type*) [Field K]

set_option synthInstance.maxHeartbeats 1600000 in

theorem thetaCoeff_eq_mul_thetaCoeff_of_D_eq_smul (F : IntermediateField K (LaurentSeries K)) (f g c₀ : F)
    (h : KaehlerDifferential.D K F f = c₀ • KaehlerDifferential.D K F g) :
    thetaCoeff K (f : LaurentSeries K) = (c₀ : LaurentSeries K) * thetaCoeff K (g : LaurentSeries K) := by
  rw [← thetaDerivation_apply K F f, ← Derivation.liftKaehlerDifferential_comp_D (thetaDerivation K F) f, h,
    map_smul, Derivation.liftKaehlerDifferential_comp_D, thetaDerivation_apply, IntermediateField.smul_def,
    smul_eq_mul]

set_option synthInstance.maxHeartbeats 1600000 in

theorem coe_eq_thetaCoeff_div_of_D_eq_smul (F : IntermediateField K (LaurentSeries K)) (f g c₀ : F)
    (h : KaehlerDifferential.D K F f = c₀ • KaehlerDifferential.D K F g)
    (hg : thetaCoeff K (g : LaurentSeries K) ≠ 0) :
    (c₀ : LaurentSeries K) = thetaCoeff K (f : LaurentSeries K) / thetaCoeff K (g : LaurentSeries K) := by
  rw [thetaCoeff_eq_mul_thetaCoeff_of_D_eq_smul K F f g c₀ h, mul_div_cancel_right₀ _ hg]

end Identification

section Range

variable (K : Type*) [Field K] (p : ℕ) [NeZero p]

end Range

section ThetaLForms

variable {K : Type*} [Field K]

theorem coeff_thetaL (f : LaurentSeries K) (n : ℤ) : (thetaL K f).coeff n = (n : K) * f.coeff n := by
  rw [thetaL_apply, HahnSeries.coeff_single_mul, one_mul, LaurentSeries.derivative_apply, LaurentSeries.hasseDeriv_coeff,
    show n - 1 + ((1 : ℕ) : ℤ) = n by push_cast; ring, Ring.choose_one_right, zsmul_eq_mul]

theorem thetaL_eq_thetaCoeff (f : LaurentSeries K) : thetaL K f = thetaCoeff K f := by
  ext n
  rw [coeff_thetaL, coeff_thetaCoeff]

end ThetaLForms

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_coe_eq_thetaL_div_of_D_eq_smul.ModularCurve"

namespace ModularCurve p2m_export "ModularCurve" "jqModC jqNModC qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_single algebraMap_laurentSeries_eq_single coeff_jqModC_neg_one thetaL thetaL_apply" end ModularCurve
p2m_open_scoped "ModularCurve" in
set_option synthInstance.maxHeartbeats 1600000 in
private theorem ModularCurve.solution_impl (K : Type*) [Field K]
    (F : IntermediateField K (LaurentSeries K)) (f g c₀ : F)
    (h : KaehlerDifferential.D K F f = c₀ • KaehlerDifferential.D K F g)
    (hg : ModularCurve.thetaL K (g : LaurentSeries K) ≠ 0) :
    (c₀ : LaurentSeries K) =
      ModularCurve.thetaL K (f : LaurentSeries K) / ModularCurve.thetaL K (g : LaurentSeries K) := by
  simp only [ModularCurve.thetaL_eq_thetaCoeff] at hg ⊢
  exact ModularCurve.coe_eq_thetaCoeff_div_of_D_eq_smul K F f g c₀ h hg

end
p2m_reactivate "P2MW.S_ModularCurve_coe_eq_thetaL_div_of_D_eq_smul.ModularCurve"

set_option synthInstance.maxHeartbeats 1600000 in
theorem solution (K : Type*) [Field K]
    (F : IntermediateField K (LaurentSeries K)) (f g c₀ : F)
    (h : KaehlerDifferential.D K F f = c₀ • KaehlerDifferential.D K F g)
    (hg : ModularCurve.thetaL K (g : LaurentSeries K) ≠ 0) :
    (c₀ : LaurentSeries K) =
      ModularCurve.thetaL K (f : LaurentSeries K) / ModularCurve.thetaL K (g : LaurentSeries K) :=
  ModularCurve.solution_impl K F f g c₀ h hg
