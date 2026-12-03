import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_CoherentBaseChange
import P2M.Util
namespace P2MW.S_CoherentBaseChange_TwoTermComplex_one_tmul_ne_zero_of_forall_nonempty_H0_linearEquiv

set_option autoImplicit false

universe u

open TensorProduct

noncomputable section

namespace P2mTwoTermH0Unimodular

variable {R : Type u} [CommRing R]

section Naturality

variable {A B : Type u} [CommRing A] [Algebra R A] [CommRing B] [Algebra R B]
  {C0 C1 : Type u} [AddCommGroup C0] [Module R C0] [AddCommGroup C1] [Module R C1]

theorem baseChange_rTensor (d : C0 →ₗ[R] C1) (φ : A →ₗ[R] B) (x : A ⊗[R] C0) :
    (d.baseChange B) (φ.rTensor C0 x) = φ.rTensor C1 (d.baseChange A x) := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul a c => simp [LinearMap.rTensor_tmul, LinearMap.baseChange_tmul]
  | add x y hx hy => simp [map_add, hx, hy]

theorem lid_baseChange_apply (d : C0 →ₗ[R] C1) (x : R ⊗[R] C0) :
    TensorProduct.lid R C1 (d.baseChange R x) = d (TensorProduct.lid R C0 x) := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul r m => rw [LinearMap.baseChange_tmul, TensorProduct.lid_tmul, TensorProduct.lid_tmul, map_smul]
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]

end Naturality

section SqZero

variable (R) (M : Type u) [AddCommGroup M] [Module R M]

@[reducible] def opModule : Module Rᵐᵒᵖ M := Module.compHom M ((RingHom.id R).fromOpposite mul_comm)

attribute [local instance] opModule

scoped instance isCentralScalar : IsCentralScalar R M := ⟨fun _ _ => rfl⟩

scoped instance isScalarTower_op : IsScalarTower R Rᵐᵒᵖ M :=
  ⟨fun r x m => by
    change (r * MulOpposite.unop x) • m = r • ((MulOpposite.unop x) • m)
    rw [mul_smul]⟩

scoped instance smulCommClass_op : SMulCommClass R Rᵐᵒᵖ M :=
  ⟨fun r x m => by
    change r • ((MulOpposite.unop x) • m) = (MulOpposite.unop x) • (r • m)
    rw [smul_comm]⟩

theorem inr_mul_eq (m : M) (x : TrivSqZeroExt R M) :
    (TrivSqZeroExt.inr m : TrivSqZeroExt R M) * x = TrivSqZeroExt.inr (x.fst • m) := by
  refine TrivSqZeroExt.ext ?_ ?_
  · simp
  · rw [TrivSqZeroExt.snd_mul]
    simp

end SqZero

section Main

variable (G : CoherentBaseChange.TwoTermComplex.{u, u} R)

variable (M : Type u) [AddCommGroup M] [Module R M]

attribute [local instance] opModule

theorem inr_smul_eq (m : M) (k : TrivSqZeroExt R M ⊗[R] G.C0) :
    (TrivSqZeroExt.inr m : TrivSqZeroExt R M) • k =
      (TrivSqZeroExt.inr m : TrivSqZeroExt R M) ⊗ₜ[R]
        TensorProduct.lid R G.C0 ((TrivSqZeroExt.fstHom R R M).toLinearMap.rTensor G.C0 k) := by
  induction k using TensorProduct.induction_on with
  | zero => simp
  | tmul x c =>
      rw [TensorProduct.smul_tmul', smul_eq_mul, inr_mul_eq, LinearMap.rTensor_tmul,
        AlgHom.toLinearMap_apply, TrivSqZeroExt.fstHom_apply, TensorProduct.lid_tmul,
        TrivSqZeroExt.inr_smul, TensorProduct.smul_tmul]
  | add x y hx hy => rw [smul_add, hx, hy, map_add, map_add, TensorProduct.tmul_add]

theorem inr_tmul_eq_zero (g₀ : G.C0) (h : ∀ m : M, (m ⊗ₜ[R] g₀ : M ⊗[R] G.C0) = 0) (m : M) (r : R) :
    ((TrivSqZeroExt.inr m : TrivSqZeroExt R M) ⊗ₜ[R] (r • g₀) : TrivSqZeroExt R M ⊗[R] G.C0) = 0 := by
  have h1 : ((TrivSqZeroExt.inrHom R M).rTensor G.C0) ((r • m) ⊗ₜ[R] g₀) =
      (TrivSqZeroExt.inr m : TrivSqZeroExt R M) ⊗ₜ[R] (r • g₀) := by
    rw [LinearMap.rTensor_tmul]
    change (TrivSqZeroExt.inr (r • m) : TrivSqZeroExt R M) ⊗ₜ[R] g₀ = _
    rw [TrivSqZeroExt.inr_smul, TensorProduct.smul_tmul]
  rw [← h1, h (r • m), map_zero]

theorem subsingleton_of_forall_tmul_eq_zero (g₀ : G.C0)
    (hker : ∀ x : G.C0, G.d x = 0 → ∃ r : R, x = r • g₀)
    (ψ : G.H0 (TrivSqZeroExt R M) ≃ₗ[TrivSqZeroExt R M] TrivSqZeroExt R M)
    (h : ∀ m : M, (m ⊗ₜ[R] g₀ : M ⊗[R] G.C0) = 0) : Subsingleton M := by

  have hkill : ∀ (m : M) (k : G.H0 (TrivSqZeroExt R M)),
      (TrivSqZeroExt.inr m : TrivSqZeroExt R M) • (k : TrivSqZeroExt R M ⊗[R] G.C0) = 0 := by
    intro m k
    set x := TensorProduct.lid R G.C0 ((TrivSqZeroExt.fstHom R R M).toLinearMap.rTensor G.C0 k) with hx
    have hdx : G.d x = 0 := by
      rw [hx, ← lid_baseChange_apply, baseChange_rTensor, LinearMap.mem_ker.mp k.2, map_zero, map_zero]
    obtain ⟨r, hr⟩ := hker x hdx
    rw [inr_smul_eq, ← hx, hr]
    exact inr_tmul_eq_zero G M g₀ h m r
  refine ⟨fun a b => ?_⟩

  have h1 : (TrivSqZeroExt.inr (a - b) : TrivSqZeroExt R M) = 0 := by
    have h2 : (TrivSqZeroExt.inr (a - b) : TrivSqZeroExt R M) • ψ.symm 1 = 0 := by
      apply Subtype.ext
      rw [Submodule.coe_smul, Submodule.coe_zero]
      exact hkill (a - b) (ψ.symm 1)
    have h3 := congrArg ψ h2
    rw [map_smul, LinearEquiv.apply_symm_apply, map_zero, smul_eq_mul, mul_one] at h3
    exact h3
  have h4 := congrArg TrivSqZeroExt.snd h1
  simp only [TrivSqZeroExt.snd_inr, TrivSqZeroExt.snd_zero] at h4
  exact sub_eq_zero.mp h4

theorem main (g₀ : G.C0)
    (hker : ∀ x : G.C0, G.d x = 0 → ∃ r : R, x = r • g₀)
    (hH0 : ∀ (C : Type u) [CommRing C] [Algebra R C], Nonempty (G.H0 C ≃ₗ[C] C))
    (C : Type u) [CommRing C] [Algebra R C] [Nontrivial C] :
    ((1 : C) ⊗ₜ[R] g₀ : C ⊗[R] G.C0) ≠ 0 := by
  intro h0
  have hall : ∀ m : C, (m ⊗ₜ[R] g₀ : C ⊗[R] G.C0) = 0 := fun m => by
    have : (m ⊗ₜ[R] g₀ : C ⊗[R] G.C0) = m • ((1 : C) ⊗ₜ[R] g₀) := by
      rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [this, h0, smul_zero]
  obtain ⟨ψ⟩ := hH0 (TrivSqZeroExt R C)
  haveI := subsingleton_of_forall_tmul_eq_zero G C g₀ hker ψ hall
  exact false_of_nontrivial_of_subsingleton C

end Main

end P2mTwoTermH0Unimodular
p2m_reactivate "P2MW.S_CoherentBaseChange_TwoTermComplex_one_tmul_ne_zero_of_forall_nonempty_H0_linearEquiv.P2mTwoTermH0Unimodular"

end
p2m_reactivate "P2MW.S_CoherentBaseChange_TwoTermComplex_one_tmul_ne_zero_of_forall_nonempty_H0_linearEquiv.P2mTwoTermH0Unimodular"

theorem solution
    {R : Type u} [CommRing R] (G : CoherentBaseChange.TwoTermComplex.{u, u} R) (g₀ : G.C0)
    (hker : ∀ x : G.C0, G.d x = 0 → ∃ r : R, x = r • g₀)
    (hH0 : ∀ (C : Type u) [CommRing C] [Algebra R C], Nonempty (G.H0 C ≃ₗ[C] C))
    (C : Type u) [CommRing C] [Algebra R C] [Nontrivial C] :
    ((1 : C) ⊗ₜ[R] g₀ : C ⊗[R] G.C0) ≠ 0 :=
  P2mTwoTermH0Unimodular.main G g₀ hker hH0 C
