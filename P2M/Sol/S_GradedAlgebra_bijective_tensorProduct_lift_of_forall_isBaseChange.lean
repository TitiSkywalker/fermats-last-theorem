import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.Graded
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_GradedAlgebra_bijective_tensorProduct_lift_of_forall_isBaseChange

set_option autoImplicit false

open TensorProduct DirectSum

universe u

namespace GradedBaseChange

variable {S : Type u} [CommRing S] (T : Type u) [CommRing T] [Algebra S T]
  (A : Type u) [CommRing A] [Algebra S A] (𝓐 : ℕ → Submodule S A) [GradedAlgebra 𝓐]
  (B : Type u) [CommRing B] [Algebra T B] [Algebra S B] [IsScalarTower S T B]
  (𝓑 : ℕ → Submodule T B) [GradedAlgebra 𝓑]
  (ϑ : A →ₐ[S] B) (hϑdeg : ∀ n, ∀ x ∈ 𝓐 n, ϑ x ∈ 𝓑 n)

abbrev piece (n : ℕ) : 𝓐 n →ₗ[S] (𝓑 n).restrictScalars S :=
  ϑ.toLinearMap.restrict (p := 𝓐 n) (q := (𝓑 n).restrictScalars S) (hϑdeg n)

abbrev φ : A ⊗[S] T →ₐ[S] B :=
  Algebra.TensorProduct.lift ϑ (IsScalarTower.toAlgHom S T B) (fun _ _ => Commute.all _ _)

theorem φ_tmul (a : A) (t : T) : φ T A B ϑ (a ⊗ₜ[S] t) = t • ϑ a := by
  rw [Algebra.TensorProduct.lift_tmul, IsScalarTower.coe_toAlgHom', Algebra.smul_def, mul_comm]

noncomputable def incl (n : ℕ) : T ⊗[S] ↥(𝓐 n) →ₗ[S] A ⊗[S] T :=
  (TensorProduct.map (𝓐 n).subtype LinearMap.id) ∘ₗ (TensorProduct.comm S T ↥(𝓐 n)).toLinearMap

@[scoped simp] theorem incl_tmul (n : ℕ) (t : T) (a : 𝓐 n) : incl T A 𝓐 n (t ⊗ₜ[S] a) = (a : A) ⊗ₜ[S] t := by
  simp [incl]

theorem φ_incl_smul (n : ℕ) (t : T) (z : T ⊗[S] ↥(𝓐 n)) :
    φ T A B ϑ (incl T A 𝓐 n (t • z)) = t • φ T A B ϑ (incl T A 𝓐 n z) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul t' a =>
    rw [TensorProduct.smul_tmul', incl_tmul, incl_tmul, φ_tmul, φ_tmul, smul_eq_mul, mul_smul]
  | add x y hx hy => simp only [smul_add, map_add, hx, hy]

variable (hbc : ∀ n, IsBaseChange T (piece T A 𝓐 B 𝓑 ϑ hϑdeg n))

noncomputable def ψn (n : ℕ) : ↥(𝓑 n) →ₗ[S] A ⊗[S] T :=
  (incl T A 𝓐 n) ∘ₗ (((hbc n).equiv.symm.toLinearMap.restrictScalars S) ∘ₗ
    ({ toFun := fun x => ⟨x.1, x.2⟩, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } :
      ↥(𝓑 n) →ₗ[S] ↥((𝓑 n).restrictScalars S)))

noncomputable def ψ : B →ₗ[S] A ⊗[S] T :=
  (DirectSum.toModule S ℕ (A ⊗[S] T) (ψn T A 𝓐 B 𝓑 ϑ hϑdeg hbc)) ∘ₗ
    ((DirectSum.decomposeLinearEquiv 𝓑).toLinearMap.restrictScalars S)

theorem ψ_of_mem {b : B} {n : ℕ} (hb : b ∈ 𝓑 n) :
    ψ T A 𝓐 B 𝓑 ϑ hϑdeg hbc b = ψn T A 𝓐 B 𝓑 ϑ hϑdeg hbc n ⟨b, hb⟩ := by
  simp only [ψ, LinearMap.comp_apply, LinearMap.restrictScalars_apply, LinearEquiv.coe_toLinearMap,
    DirectSum.decomposeLinearEquiv_apply, DirectSum.decompose_of_mem 𝓑 hb]
  exact DirectSum.toModule_lof (M := fun n => ↥(𝓑 n)) S n (⟨b, hb⟩ : ↥(𝓑 n))

theorem φ_ψn (n : ℕ) (x : ↥((𝓑 n).restrictScalars S)) :
    φ T A B ϑ (incl T A 𝓐 n ((hbc n).equiv.symm x)) = (x : B) := by
  induction x using (hbc n).inductionOn with
  | zero => simp
  | tmul m =>
    rw [IsBaseChange.equiv_symm_apply, incl_tmul, φ_tmul, one_smul]
    rfl
  | smul t y hy =>
    rw [LinearEquiv.map_smul, φ_incl_smul, hy]
    rfl
  | add y₁ y₂ h₁ h₂ =>
    rw [map_add, map_add, map_add, h₁, h₂]
    rfl

theorem φ_ψ (b : B) : φ T A B ϑ (ψ T A 𝓐 B 𝓑 ϑ hϑdeg hbc b) = b := by
  classical
  conv_rhs => rw [← DirectSum.sum_support_decompose 𝓑 b]
  conv_lhs => rw [← DirectSum.sum_support_decompose 𝓑 b]
  rw [map_sum, map_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [ψ_of_mem T A 𝓐 B 𝓑 ϑ hϑdeg hbc (DirectSum.decompose 𝓑 b n).2]
  exact φ_ψn T A 𝓐 B 𝓑 ϑ hϑdeg hbc n ⟨_, (DirectSum.decompose 𝓑 b n).2⟩

theorem ψ_φ_tmul_of_mem {a : A} {n : ℕ} (ha : a ∈ 𝓐 n) (t : T) :
    ψ T A 𝓐 B 𝓑 ϑ hϑdeg hbc (φ T A B ϑ (a ⊗ₜ[S] t)) = a ⊗ₜ[S] t := by
  rw [φ_tmul]
  have hmem : t • ϑ a ∈ 𝓑 n := Submodule.smul_mem _ _ (hϑdeg n a ha)
  rw [ψ_of_mem T A 𝓐 B 𝓑 ϑ hϑdeg hbc hmem]
  have heq : (⟨t • ϑ a, hmem⟩ : ↥((𝓑 n).restrictScalars S)) = t • piece T A 𝓐 B 𝓑 ϑ hϑdeg n ⟨a, ha⟩ := rfl
  simp only [ψn, LinearMap.comp_apply, LinearMap.restrictScalars_apply, LinearEquiv.coe_toLinearMap]
  change incl T A 𝓐 n ((hbc n).equiv.symm (⟨t • ϑ a, hmem⟩ : ↥((𝓑 n).restrictScalars S))) = a ⊗ₜ[S] t
  rw [heq, LinearEquiv.map_smul, IsBaseChange.equiv_symm_apply, TensorProduct.smul_tmul', smul_eq_mul, mul_one,
    incl_tmul]

theorem ψ_φ (z : A ⊗[S] T) : ψ T A 𝓐 B 𝓑 ϑ hϑdeg hbc (φ T A B ϑ z) = z := by
  classical
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul a t =>
    conv_lhs => rw [← DirectSum.sum_support_decompose 𝓐 a]
    conv_rhs => rw [← DirectSum.sum_support_decompose 𝓐 a]
    rw [TensorProduct.sum_tmul, map_sum, map_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    exact ψ_φ_tmul_of_mem T A 𝓐 B 𝓑 ϑ hϑdeg hbc (DirectSum.decompose 𝓐 a n).2 t
  | add x y hx hy => rw [map_add, map_add, hx, hy]

end GradedBaseChange
p2m_reactivate "P2MW.S_GradedAlgebra_bijective_tensorProduct_lift_of_forall_isBaseChange.GradedBaseChange"

open GradedBaseChange in
theorem solution
    {S : Type u} [CommRing S] (T : Type u) [CommRing T] [Algebra S T]
    (A : Type u) [CommRing A] [Algebra S A] (𝓐 : ℕ → Submodule S A) [GradedAlgebra 𝓐]
    (B : Type u) [CommRing B] [Algebra T B] [Algebra S B] [IsScalarTower S T B]
    (𝓑 : ℕ → Submodule T B) [GradedAlgebra 𝓑]
    (ϑ : A →ₐ[S] B) (hϑdeg : ∀ n, ∀ x ∈ 𝓐 n, ϑ x ∈ 𝓑 n)
    (hbc : ∀ n, IsBaseChange T ((ϑ.toLinearMap.restrict (p := 𝓐 n) (q := (𝓑 n).restrictScalars S) (hϑdeg n))
      : 𝓐 n →ₗ[S] (𝓑 n).restrictScalars S)) :
    Function.Bijective
      (Algebra.TensorProduct.lift ϑ (IsScalarTower.toAlgHom S T B) (fun _ _ => Commute.all _ _) : A ⊗[S] T →ₐ[S] B) := by
  refine ⟨fun x y hxy => ?_, fun b => ⟨ψ T A 𝓐 B 𝓑 ϑ hϑdeg hbc b, φ_ψ T A 𝓐 B 𝓑 ϑ hϑdeg hbc b⟩⟩
  have := congrArg (ψ T A 𝓐 B 𝓑 ϑ hϑdeg hbc) hxy
  rwa [ψ_φ, ψ_φ] at this

end S_GradedAlgebra_bijective_tensorProduct_lift_of_forall_isBaseChange
end P2MW

-- merged from Theorems/Thm_GradedAlgebra_bijective_tensorProduct_lift_of_forall_isBaseChange.lean
section
set_option autoImplicit false

universe u

open TensorProduct

theorem GradedAlgebra.bijective_tensorProduct_lift_of_forall_isBaseChange
    {S : Type u} [CommRing S] (T : Type u) [CommRing T] [Algebra S T]
    (A : Type u) [CommRing A] [Algebra S A] (𝓐 : ℕ → Submodule S A) [GradedAlgebra 𝓐]
    (B : Type u) [CommRing B] [Algebra T B] [Algebra S B] [IsScalarTower S T B]
    (𝓑 : ℕ → Submodule T B) [GradedAlgebra 𝓑]
    (ϑ : A →ₐ[S] B) (hϑdeg : ∀ n, ∀ x ∈ 𝓐 n, ϑ x ∈ 𝓑 n)
    (hbc : ∀ n, IsBaseChange T ((ϑ.toLinearMap.restrict (p := 𝓐 n) (q := (𝓑 n).restrictScalars S) (hϑdeg n))
      : 𝓐 n →ₗ[S] (𝓑 n).restrictScalars S)) :
    Function.Bijective
      (Algebra.TensorProduct.lift ϑ (IsScalarTower.toAlgHom S T B) (fun _ _ => Commute.all _ _) : A ⊗[S] T →ₐ[S] B) := by p2m_exact_reverting @_root_.P2MW.S_GradedAlgebra_bijective_tensorProduct_lift_of_forall_isBaseChange.solution

end
