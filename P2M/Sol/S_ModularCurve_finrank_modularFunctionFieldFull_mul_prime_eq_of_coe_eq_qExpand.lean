import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Algebra.Spectrum
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.FieldTheory.Relrank
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_X0
import Theorems.Thm_ModularCurve_relfinrank_qExpand_full
namespace P2MW.S_ModularCurve_finrank_modularFunctionFieldFull_mul_prime_eq_of_coe_eq_qExpand
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

open ModularCurve

universe v

theorem finrank_eq_of_bijective_smul {R : Type*} {R' : Type*} {N N' : Type v} [Semiring R] [Semiring R']
    [AddCommMonoid N] [AddCommMonoid N'] [Module R N] [Module R' N'] (i : R → R') (j : N ≃+ N')
    (hi : Function.Bijective i) (hc : ∀ (r : R) (m : N), j (r • m) = i r • j m) :
    Module.finrank R N = Module.finrank R' N' := by
  unfold Module.finrank
  rw [rank_eq_of_equiv_equiv i j hi hc]

theorem solution
    (M ℓ : ℕ) [NeZero M] [Fact ℓ.Prime] (M' : ℕ) [NeZero M'] (hM' : M' = M * ℓ)
    (φ : ↥(modularFunctionFieldFull M) →+* ↥(modularFunctionFieldFull M'))
    (hφ : ∀ f : ↥(modularFunctionFieldFull M),
      ((φ f : ↥(modularFunctionFieldFull M')) : LaurentSeries ℚ) = qExpand ℚ ℓ ((f : ↥(modularFunctionFieldFull M)) : LaurentSeries ℚ)) :
    @Module.finrank ↥(modularFunctionFieldFull M) ↥(modularFunctionFieldFull M') _ _ φ.toAlgebra.toModule =
      (if ℓ ∣ M then ℓ else ℓ + 1) := by
  subst hM'
  letI : Algebra ↥(modularFunctionFieldFull M) ↥(modularFunctionFieldFull (M * ℓ)) := φ.toAlgebra
  set A : IntermediateField ℚ (LaurentSeries ℚ) := (modularFunctionFieldFull M).map (qExpandₐ ℓ) with hA
  have hle : A ≤ modularFunctionFieldFull (M * ℓ) := full_degeneracy_map_le M ℓ
  have key := relfinrank_qExpand_full M ℓ
  rw [IntermediateField.relfinrank_eq_finrank_of_le hle] at key
  rw [← key]

  have hmemA : ∀ f : ↥(modularFunctionFieldFull M), qExpand ℚ ℓ (f : LaurentSeries ℚ) ∈ A := fun f => by
    show _ ∈ (A : Set (LaurentSeries ℚ))
    rw [hA, IntermediateField.coe_map]
    exact ⟨f, f.2, qExpandₐ_apply ℓ _⟩
  let i : ↥(modularFunctionFieldFull M) → ↥A := fun f => ⟨qExpand ℚ ℓ (f : LaurentSeries ℚ), hmemA f⟩
  have hi : Function.Bijective i := by
    constructor
    · intro a b hab
      apply Subtype.ext
      exact (qExpand ℚ ℓ).injective (congrArg Subtype.val hab)
    · rintro ⟨y, hy⟩
      have hy' : y ∈ (A : Set (LaurentSeries ℚ)) := hy
      rw [hA, IntermediateField.coe_map] at hy'
      obtain ⟨x, hx, rfl⟩ := hy'
      exact ⟨⟨x, hx⟩, Subtype.ext (qExpandₐ_apply ℓ x).symm⟩
  refine finrank_eq_of_bijective_smul (R := ↥(modularFunctionFieldFull M)) (R' := ↥A)
    (N := ↥(modularFunctionFieldFull (M * ℓ))) (N' := ↥(IntermediateField.extendScalars hle)) i (AddEquiv.refl _) hi ?_
  intro r m
  apply Subtype.ext
  change ((φ r : ↥(modularFunctionFieldFull (M * ℓ))) : LaurentSeries ℚ) * (m : LaurentSeries ℚ) =
    qExpand ℚ ℓ (r : LaurentSeries ℚ) * (m : LaurentSeries ℚ)
  rw [hφ]
