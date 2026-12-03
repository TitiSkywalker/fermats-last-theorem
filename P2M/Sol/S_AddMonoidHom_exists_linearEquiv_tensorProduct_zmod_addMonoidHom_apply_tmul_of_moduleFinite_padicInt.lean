import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_AddMonoidHom_exists_linearEquiv_tensorProduct_zmod_addMonoidHom_apply_tmul_of_moduleFinite_padicInt

set_option autoImplicit false

noncomputable section

open scoped TensorProduct

namespace HomTensorZMod

variable (p : ℕ) [Fact p.Prime] (P : Type*) [AddCommGroup P] [Module ℤ_[p] P]

def pSub : AddSubgroup P := (LinearMap.range (DistribSMul.toLinearMap ℤ_[p] P (p : ℤ_[p]))).toAddSubgroup

theorem nsmul_mem_pSub (x : P) : p • x ∈ pSub p P := by
  refine ⟨x, ?_⟩
  change (p : ℤ_[p]) • x = p • x
  exact Nat.cast_smul_eq_nsmul ℤ_[p] p x

abbrev V : Type _ := P ⧸ pSub p P

scoped instance moduleV : Module (ZMod p) (V p P) := QuotientAddGroup.zmodModule (nsmul_mem_pSub p P)

theorem exists_eq_natCast_add_mul (r : ℤ_[p]) : ∃ (n : ℕ) (r' : ℤ_[p]), r = n + p * r' := by
  obtain ⟨c, hc⟩ := Ideal.mem_span_singleton.mp (PadicInt.appr_spec 1 r)
  refine ⟨r.appr 1, c, ?_⟩
  rw [pow_one] at hc
  linear_combination hc

scoped instance finiteV [Module.Finite ℤ_[p] P] : Module.Finite (ZMod p) (V p P) := by
  obtain ⟨s, hs⟩ := (‹Module.Finite ℤ_[p] P›).fg_top
  classical
  refine ⟨⟨s.image (QuotientAddGroup.mk' (pSub p P)), ?_⟩⟩
  rw [eq_top_iff]
  rintro v -
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk'_surjective (pSub p P) v
  have hx : x ∈ Submodule.span ℤ_[p] (s : Set P) := by rw [hs]; exact Submodule.mem_top
  induction hx using Submodule.span_induction with
  | mem y hy =>
    exact Submodule.subset_span (Finset.mem_coe.mpr (Finset.mem_image_of_mem _ hy))
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add y z _ _ hy hz => rw [map_add]; exact Submodule.add_mem _ hy hz
  | smul c y _ hy =>
    obtain ⟨n, c', rfl⟩ := exists_eq_natCast_add_mul p c
    have h' : ((n : ℤ_[p]) + p * c') • y = n • y + p • (c' • y) := by
      rw [add_smul, Nat.cast_smul_eq_nsmul, mul_smul, Nat.cast_smul_eq_nsmul]
    have hp0 : QuotientAddGroup.mk' (pSub p P) (p • (c' • y)) = 0 :=
      (QuotientAddGroup.eq_zero_iff _).mpr (nsmul_mem_pSub p P _)
    rw [h', map_add, hp0, add_zero, map_nsmul]
    exact Submodule.smul_of_tower_mem _ n hy

section Lift

variable {P}
variable (W : Type*) [AddCommGroup W] [Module (ZMod p) W]

theorem apply_eq_zero_of_mem_pSub (φ : P →+ W) (x : P) (hx : x ∈ pSub p P) : φ x = 0 := by
  obtain ⟨y, rfl⟩ := hx
  change φ ((p : ℤ_[p]) • y) = 0
  rw [Nat.cast_smul_eq_nsmul, map_nsmul, ← Nat.cast_smul_eq_nsmul (ZMod p), ZMod.natCast_self, zero_smul]

def liftEquiv : (P →+ W) ≃ₗ[ZMod p] (V p P →ₗ[ZMod p] W) where
  toFun φ := (QuotientAddGroup.lift (pSub p P) φ (apply_eq_zero_of_mem_pSub p W φ)).toZModLinearMap p
  invFun ψ := ψ.toAddMonoidHom.comp (QuotientAddGroup.mk' (pSub p P))
  map_add' φ ψ := by
    refine LinearMap.ext fun v => ?_
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk'_surjective (pSub p P) v
    rfl
  map_smul' c φ := by
    refine LinearMap.ext fun v => ?_
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk'_surjective (pSub p P) v
    rfl
  left_inv φ := by ext x; rfl
  right_inv ψ := by
    refine LinearMap.ext fun v => ?_
    obtain ⟨x, rfl⟩ := QuotientAddGroup.mk'_surjective (pSub p P) v
    rfl

theorem liftEquiv_apply_mk (φ : P →+ W) (x : P) :
    liftEquiv p W φ (QuotientAddGroup.mk' (pSub p P) x) = φ x := rfl

theorem liftEquiv_symm_apply (ψ : V p P →ₗ[ZMod p] W) (x : P) :
    (liftEquiv p W).symm ψ x = ψ (QuotientAddGroup.mk' (pSub p P) x) := rfl

end Lift

section Main

variable (B : Type*) [CommRing B] [Algebra (ZMod p) B]

def toB : (P →+ ZMod p) →ₗ[ZMod p] (P →+ B) where
  toFun φ := (algebraMap (ZMod p) B).toAddMonoidHom.comp φ
  map_add' φ ψ := by ext x; simp
  map_smul' c φ := by
    ext x
    simp [Algebra.smul_def]

omit [Module ℤ_[p] P] in
@[scoped simp]
theorem toB_apply (φ : P →+ ZMod p) (x : P) : toB p P B φ x = algebraMap (ZMod p) B (φ x) := rfl

def E : B ⊗[ZMod p] (P →+ ZMod p) →ₗ[B] (P →+ B) :=
  (toB p P B).liftBaseChange B

omit [Module ℤ_[p] P] in
theorem E_tmul (b : B) (φ : P →+ ZMod p) (x : P) : E p P B (b ⊗ₜ[ZMod p] φ) x = b * algebraMap (ZMod p) B (φ x) :=
  rfl

variable [Module.Finite ℤ_[p] P]

def Ecomp : B ⊗[ZMod p] (P →+ ZMod p) ≃ₗ[ZMod p] (P →+ B) :=
  ((TensorProduct.AlgebraTensorModule.congr (LinearEquiv.refl B B) (liftEquiv p (ZMod p))).restrictScalars
      (ZMod p)).trans <|
    (TensorProduct.comm (ZMod p) B (Module.Dual (ZMod p) (V p P))).trans <|
      (dualTensorHomEquiv (ZMod p) (V p P) B).trans (liftEquiv p B).symm

theorem Ecomp_tmul (b : B) (φ : P →+ ZMod p) (x : P) :
    Ecomp p P B (b ⊗ₜ[ZMod p] φ) x = b * algebraMap (ZMod p) B (φ x) := by
  simp only [Ecomp, LinearEquiv.trans_apply, LinearEquiv.restrictScalars_apply,
    TensorProduct.AlgebraTensorModule.congr_tmul, LinearEquiv.refl_apply, TensorProduct.comm_tmul]
  rw [liftEquiv_symm_apply, dualTensorHomEquiv, LinearEquiv.ofBijective_apply, dualTensorHom_apply,
    liftEquiv_apply_mk, Algebra.smul_def, mul_comm]

theorem E_eq_Ecomp (z : B ⊗[ZMod p] (P →+ ZMod p)) : E p P B z = Ecomp p P B z := by
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | tmul b φ => exact AddMonoidHom.ext fun x => (E_tmul p P B b φ x).trans (Ecomp_tmul p P B b φ x).symm
  | add x y hx hy => simp only [map_add, hx, hy]

theorem E_bijective : Function.Bijective (E p P B) := by
  have : (E p P B : B ⊗[ZMod p] (P →+ ZMod p) → (P →+ B)) = Ecomp p P B := funext (E_eq_Ecomp p P B)
  rw [this]
  exact (Ecomp p P B).bijective

def Eequiv : B ⊗[ZMod p] (P →+ ZMod p) ≃ₗ[B] (P →+ B) :=
  LinearEquiv.ofBijective (E p P B) (E_bijective p P B)

theorem Eequiv_tmul (b : B) (φ : P →+ ZMod p) (x : P) :
    Eequiv p P B (b ⊗ₜ[ZMod p] φ) x = b * algebraMap (ZMod p) B (φ x) :=
  rfl

end Main

end HomTensorZMod
p2m_reactivate "P2MW.S_AddMonoidHom_exists_linearEquiv_tensorProduct_zmod_addMonoidHom_apply_tmul_of_moduleFinite_padicInt.HomTensorZMod"

theorem solution
    (p : ℕ) [Fact p.Prime] (P : Type*) [AddCommGroup P] [Module ℤ_[p] P] [Module.Finite ℤ_[p] P]
    (B : Type*) [CommRing B] [Algebra (ZMod p) B] :
    ∃ e : B ⊗[ZMod p] (P →+ ZMod p) ≃ₗ[B] (P →+ B),
      ∀ (b : B) (φ : P →+ ZMod p) (x : P), e (b ⊗ₜ[ZMod p] φ) x = b * algebraMap (ZMod p) B (φ x) :=
  ⟨HomTensorZMod.Eequiv p P B, HomTensorZMod.Eequiv_tmul p P B⟩

end
end S_AddMonoidHom_exists_linearEquiv_tensorProduct_zmod_addMonoidHom_apply_tmul_of_moduleFinite_padicInt
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_exists_linearEquiv_tensorProduct_zmod_addMonoidHom_apply_tmul_of_moduleFinite_padicInt.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem AddMonoidHom.exists_linearEquiv_tensorProduct_zmod_addMonoidHom_apply_tmul_of_moduleFinite_padicInt
    (p : ℕ) [Fact p.Prime] (P : Type*) [AddCommGroup P] [Module ℤ_[p] P] [Module.Finite ℤ_[p] P]
    (B : Type*) [CommRing B] [Algebra (ZMod p) B] :
    ∃ e : B ⊗[ZMod p] (P →+ ZMod p) ≃ₗ[B] (P →+ B),
      ∀ (b : B) (φ : P →+ ZMod p) (x : P), e (b ⊗ₜ[ZMod p] φ) x = b * algebraMap (ZMod p) B (φ x) := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_exists_linearEquiv_tensorProduct_zmod_addMonoidHom_apply_tmul_of_moduleFinite_padicInt.solution

end
