import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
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
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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

namespace P2MW.S_Algebra_adjoin_div_tensorProduct_bijective_of_flat

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {C : Type*} [CommRing C] (I : Ideal C) (a : C)
    (S : Type*) [CommRing S] [Algebra C S] [IsLocalization.Away a S]
    {C' : Type*} [CommRing C'] [Algebra C C'] [Module.Flat C C']
    (S' : Type*) [CommRing S'] [Algebra C' S'] [Algebra C S'] [IsScalarTower C C' S']
    [IsLocalization.Away (algebraMap C C' a) S'] (φ : S →ₐ[C] S') :
    let B : Subalgebra C S := Algebra.adjoin C {x : S | ∃ i ∈ I, x * algebraMap C S a = algebraMap C S i}
    let B' : Subalgebra C' S' :=
      Algebra.adjoin C' {x : S' | ∃ i ∈ I.map (algebraMap C C'), x * algebraMap C' S' (algebraMap C C' a) = algebraMap C' S' i}
    let θ : C' ⊗[C] ↥B →ₐ[C'] S' :=
      Algebra.TensorProduct.lift (Algebra.ofId C' S') (φ.comp B.val) (fun _ _ => Commute.all _ _)
    Function.Injective θ ∧ ∀ x : S', x ∈ Set.range θ ↔ x ∈ B' := by
  intro B B' θ
  classical
  have hφC : ∀ c : C, φ (algebraMap C S c) = algebraMap C' S' (algebraMap C C' c) := by
    intro c; rw [φ.commutes, IsScalarTower.algebraMap_apply C C' S']
  have hθ : ∀ (c' : C') (b : ↥B), θ (c' ⊗ₜ[C] b) = algebraMap C' S' c' * φ (b : S) :=
    fun c' b => Algebra.TensorProduct.lift_tmul _ _ _ c' b
  obtain ⟨u, hu⟩ := (IsLocalization.Away.algebraMap_isUnit (S := S') (algebraMap C C' a))

  let ψ : C' ⊗[C] S →ₐ[C'] S' :=
    Algebra.TensorProduct.lift (Algebra.ofId C' S') φ (fun _ _ => Commute.all _ _)
  haveI : IsLocalization (Algebra.algebraMapSubmonoid C' (Submonoid.powers a)) (C' ⊗[C] S) :=
    IsLocalization.tensor S (Submonoid.powers a)
  haveI : IsLocalization (Algebra.algebraMapSubmonoid C' (Submonoid.powers a)) S' := inferInstance
  have hψ : ∀ (c' : C') (s : S), ψ (c' ⊗ₜ[C] s) = algebraMap C' S' c' * φ s :=
    fun c' s => Algebra.TensorProduct.lift_tmul _ _ _ c' s
  let e : C' ⊗[C] S ≃ₐ[C'] S' := IsLocalization.algEquiv (Algebra.algebraMapSubmonoid C' (Submonoid.powers a)) _ _
  have hψe : ψ = e.toAlgHom :=
    (IsLocalization.algHom_subsingleton (Algebra.algebraMapSubmonoid C' (Submonoid.powers a))).elim _ _
  have hψbij : Function.Bijective ψ := by rw [hψe]; exact e.bijective

  let ι : C' ⊗[C] ↥B →ₐ[C'] C' ⊗[C] S := Algebra.TensorProduct.map (AlgHom.id C' C') B.val
  have hθfac : ∀ t, θ t = ψ (ι t) := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul c' b =>
      rw [hθ, show ι (c' ⊗ₜ[C] b) = c' ⊗ₜ[C] (b : S) from rfl]
      exact (hψ c' (b : S)).symm
    | add x y hx hy => rw [map_add, hx, hy, map_add, map_add]
  have hιlin : ∀ t, ι t = (B.val.toLinearMap.lTensor C') t := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul c' b => rfl
    | add x y hx hy => rw [map_add, hx, hy, map_add]
  have hιinj : Function.Injective ι := by
    have : (ι : C' ⊗[C] ↥B → C' ⊗[C] S) = (B.val.toLinearMap.lTensor C') := funext hιlin
    rw [this]
    exact Module.Flat.lTensor_preserves_injective_linearMap _ (fun x y h => Subtype.ext h)
  have hinj : Function.Injective θ := by
    have : (θ : C' ⊗[C] ↥B → S') = ψ ∘ ι := funext hθfac
    rw [this]
    exact hψbij.1.comp hιinj

  have hgen : ∀ x : S, (∃ i ∈ I, x * algebraMap C S a = algebraMap C S i) → φ x ∈ B' := by
    rintro x ⟨i, hi, hx⟩
    apply Algebra.subset_adjoin
    refine ⟨algebraMap C C' i, Ideal.mem_map_of_mem _ hi, ?_⟩
    calc φ x * algebraMap C' S' (algebraMap C C' a) = φ x * φ (algebraMap C S a) := by rw [hφC]
      _ = φ (x * algebraMap C S a) := (map_mul φ _ _).symm
      _ = φ (algebraMap C S i) := by rw [hx]
      _ = algebraMap C' S' (algebraMap C C' i) := hφC i
  have hφB : ∀ y : S, y ∈ B → φ y ∈ B' := by
    intro y hy
    induction hy using Algebra.adjoin_induction with
    | mem x hx => exact hgen x hx
    | algebraMap c => rw [hφC]; exact Subalgebra.algebraMap_mem _ _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy
  have hsub : ∀ t : C' ⊗[C] ↥B, θ t ∈ B' := by
    intro t
    induction t using TensorProduct.induction_on with
    | zero => rw [map_zero]; exact zero_mem _
    | tmul c' b => rw [hθ]; exact mul_mem (Subalgebra.algebraMap_mem _ _) (hφB _ b.2)
    | add x y hx hy => rw [map_add]; exact add_mem hx hy

  have hcore : ∀ i' : C', i' ∈ I.map (algebraMap C C') → algebraMap C' S' i' * ↑u⁻¹ ∈ Set.range θ := by
    intro i' hi'
    induction hi' using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨i, hi, rfl⟩ := hz
      let xi : S := algebraMap C S i * IsLocalization.Away.invSelf a
      have hxi : xi * algebraMap C S a = algebraMap C S i := by
        show algebraMap C S i * IsLocalization.Away.invSelf a * algebraMap C S a = algebraMap C S i
        rw [mul_assoc, mul_comm (IsLocalization.Away.invSelf a), IsLocalization.Away.mul_invSelf, mul_one]
      have hxiB : xi ∈ B := Algebra.subset_adjoin ⟨i, hi, hxi⟩
      refine ⟨(1 : C') ⊗ₜ[C] ⟨xi, hxiB⟩, ?_⟩
      show θ ((1 : C') ⊗ₜ[C] ⟨xi, hxiB⟩) = _
      rw [hθ, map_one, one_mul, Units.eq_mul_inv_iff_mul_eq, hu]
      calc φ xi * algebraMap C' S' (algebraMap C C' a) = φ xi * φ (algebraMap C S a) := by rw [hφC]
        _ = φ (xi * algebraMap C S a) := (map_mul φ _ _).symm
        _ = φ (algebraMap C S i) := by rw [hxi]
        _ = algebraMap C' S' (algebraMap C C' i) := hφC i
    | zero => exact ⟨0, by rw [map_zero, map_zero, zero_mul]⟩
    | add z w _ _ hz hw =>
      obtain ⟨tz, htz⟩ := hz
      obtain ⟨tw, htw⟩ := hw
      exact ⟨tz + tw, by rw [map_add, htz, htw, map_add, add_mul]⟩
    | smul c z _ hz =>
      obtain ⟨tz, htz⟩ := hz
      exact ⟨c • tz, by rw [map_smul, htz, smul_eq_mul, map_mul, Algebra.smul_def, mul_assoc]⟩
  have hsup : ∀ x : S', x ∈ B' → x ∈ Set.range θ := by
    intro x hx
    have hR : (θ.range : Set S') = Set.range θ := rfl
    rw [← hR]
    refine Algebra.adjoin_le ?_ hx
    rintro y ⟨i', hi', hy⟩
    have hy' : y = algebraMap C' S' i' * ↑u⁻¹ := by
      rw [Units.eq_mul_inv_iff_mul_eq, hu]; exact hy
    rw [hy']
    exact hcore i' hi'
  exact ⟨hinj, fun x => ⟨fun ⟨t, ht⟩ => ht ▸ hsub t, hsup x⟩⟩

end S_Algebra_adjoin_div_tensorProduct_bijective_of_flat
end P2MW

-- merged from Theorems/Thm_Algebra_adjoin_div_tensorProduct_bijective_of_flat.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.adjoin_div_tensorProduct_bijective_of_flat
    {C : Type*} [CommRing C] (I : Ideal C) (a : C)
    (S : Type*) [CommRing S] [Algebra C S] [IsLocalization.Away a S]
    {C' : Type*} [CommRing C'] [Algebra C C'] [Module.Flat C C']
    (S' : Type*) [CommRing S'] [Algebra C' S'] [Algebra C S'] [IsScalarTower C C' S']
    [IsLocalization.Away (algebraMap C C' a) S'] (φ : S →ₐ[C] S') :
    let B : Subalgebra C S := Algebra.adjoin C {x : S | ∃ i ∈ I, x * algebraMap C S a = algebraMap C S i}
    let B' : Subalgebra C' S' :=
      Algebra.adjoin C' {x : S' | ∃ i ∈ I.map (algebraMap C C'), x * algebraMap C' S' (algebraMap C C' a) = algebraMap C' S' i}
    let θ : C' ⊗[C] ↥B →ₐ[C'] S' :=
      Algebra.TensorProduct.lift (Algebra.ofId C' S') (φ.comp B.val) (fun _ _ => Commute.all _ _)
    Function.Injective θ ∧ ∀ x : S', x ∈ Set.range θ ↔ x ∈ B' := by p2m_exact_reverting @_root_.P2MW.S_Algebra_adjoin_div_tensorProduct_bijective_of_flat.solution

end
