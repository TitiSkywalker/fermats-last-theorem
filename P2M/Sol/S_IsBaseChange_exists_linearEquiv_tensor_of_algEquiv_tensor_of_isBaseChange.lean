import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsBaseChange_exists_linearEquiv_tensor_of_algEquiv_tensor_of_isBaseChange

set_option autoImplicit false

open scoped TensorProduct

universe u v w

theorem solution
    {R₀ : Type u} [CommRing R₀] {R : Type u} [CommRing R] [Algebra R₀ R]
    {Γ₀ : Type u} [CommRing Γ₀] [Algebra R₀ Γ₀]
    {S : Type u} [CommRing S] [Algebra R₀ S] [Algebra R S] [IsScalarTower R₀ R S]
    (ψ : Γ₀ →ₐ[R₀] S) (θ : Γ₀ ⊗[R₀] R ≃ₐ[R₀] S)
    (hθ₁ : ∀ a : Γ₀, θ (a ⊗ₜ (1 : R)) = ψ a) (hθ₂ : ∀ r : R, θ ((1 : Γ₀) ⊗ₜ r) = algebraMap R S r)
    {L₀ : Type v} [AddCommGroup L₀] [Module R₀ L₀]
    {L : Type v} [AddCommGroup L] [Module R L] (eL : R ⊗[R₀] L₀ ≃ₗ[R] L)
    {N₀ : Type w} [AddCommGroup N₀] [Module R₀ N₀] [Module Γ₀ N₀] [IsScalarTower R₀ Γ₀ N₀]
    (f₀ : L₀ →ₗ[R₀] N₀) (hf₀ : IsBaseChange Γ₀ f₀)
    {N : Type w} [AddCommGroup N] [Module R N] [Module S N] [IsScalarTower R S N]
    (f : L →ₗ[R] N) (hf : IsBaseChange S f) :
    ∃ Φ : R ⊗[R₀] N₀ ≃ₗ[R] N,
      (∀ x₀ : L₀, Φ ((1 : R) ⊗ₜ f₀ x₀) = f (eL ((1 : R) ⊗ₜ x₀))) ∧
      (∀ (r : R) (γ : Γ₀) (n₀ : N₀), Φ (r ⊗ₜ (γ • n₀)) = r • (ψ γ • Φ ((1 : R) ⊗ₜ n₀))) ∧
      (∀ (N' : Type w) [AddCommGroup N'] [Module R N'] (g g' : R ⊗[R₀] N₀ →ₗ[R] N'),
          (∀ (r : R) (γ : Γ₀) (x₀ : L₀), g (r ⊗ₜ (γ • f₀ x₀)) = g' (r ⊗ₜ (γ • f₀ x₀))) → g = g') := by
  classical

  letI mL : Module R₀ L := Module.compHom L (algebraMap R₀ R)
  haveI tL : IsScalarTower R₀ R L := ⟨fun r₀ r x => by rw [Algebra.smul_def, mul_smul]; rfl⟩
  letI mN : Module R₀ N := Module.compHom N (algebraMap R₀ S)
  haveI tNS : IsScalarTower R₀ S N := ⟨fun r₀ s x => by rw [Algebra.smul_def, mul_smul]; rfl⟩
  haveI tNR : IsScalarTower R₀ R N := ⟨fun r₀ r x => by
    rw [Algebra.smul_def, mul_smul, ← algebraMap_smul S (algebraMap R₀ R r₀), ← IsScalarTower.algebraMap_apply]; rfl⟩

  let l : L₀ →ₗ[R₀] L :=
    { toFun := fun x₀ => eL ((1 : R) ⊗ₜ x₀)
      map_add' := fun x y => by rw [TensorProduct.tmul_add, map_add]
      map_smul' := fun r₀ x => by
        rw [RingHom.id_apply, TensorProduct.tmul_smul, ← algebraMap_smul R r₀, LinearEquiv.map_smul]; rfl }
  have hl : ∀ x₀, l x₀ = eL ((1 : R) ⊗ₜ x₀) := fun _ => rfl
  have hL : IsBaseChange R l := IsBaseChange.of_equiv eL (fun x => rfl)

  have hF : IsBaseChange S ((f.restrictScalars R₀).comp l) := IsBaseChange.comp hL hf

  let θ' : R ⊗[R₀] Γ₀ ≃ₐ[R₀] S := (Algebra.TensorProduct.comm R₀ R Γ₀).trans θ
  have hθ' : ∀ (r : R) (γ : Γ₀), θ' (r ⊗ₜ γ) = θ (γ ⊗ₜ r) := fun r γ => by
    show θ ((Algebra.TensorProduct.comm R₀ R Γ₀) (r ⊗ₜ γ)) = _
    rw [Algebra.TensorProduct.comm_tmul]
  let eS : R ⊗[R₀] Γ₀ ≃ₗ[R] S :=
    { θ'.toLinearEquiv with
      map_smul' := fun r z => by
        show θ' (r • z) = r • θ' z
        rw [Algebra.smul_def, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_self_apply, map_mul, hθ',
          hθ₂, ← Algebra.smul_def] }
  have heS : ∀ z, eS z = θ' z := fun _ => rfl
  have hS : IsBaseChange R ψ.toLinearMap :=
    IsBaseChange.of_equiv eS (fun γ => by rw [heS, hθ', hθ₁]; rfl)

  let e₀ : N₀ ≃ₗ[R₀] Γ₀ ⊗[R₀] L₀ := hf₀.equiv.symm.restrictScalars R₀
  let Φ : R ⊗[R₀] N₀ ≃ₗ[R] N :=
    (e₀.baseChange R₀ R N₀ (Γ₀ ⊗[R₀] L₀)) ≪≫ₗ
      (TensorProduct.AlgebraTensorModule.assoc R₀ R₀ R R Γ₀ L₀).symm ≪≫ₗ
      (TensorProduct.AlgebraTensorModule.congr hS.equiv (LinearEquiv.refl R₀ L₀)) ≪≫ₗ
      (hF.equiv.restrictScalars R)

  have hΦ : ∀ (r : R) (γ : Γ₀) (x₀ : L₀), Φ (r ⊗ₜ (γ • f₀ x₀)) = r • (ψ γ • f (eL ((1 : R) ⊗ₜ x₀))) := by
    intro r γ x₀
    have h1 : e₀ (γ • f₀ x₀) = γ ⊗ₜ x₀ := by
      show hf₀.equiv.symm (γ • f₀ x₀) = γ ⊗ₜ x₀
      rw [LinearEquiv.map_smul, IsBaseChange.equiv_symm_apply, TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    show hF.equiv ((TensorProduct.AlgebraTensorModule.congr hS.equiv (LinearEquiv.refl R₀ L₀))
      ((TensorProduct.AlgebraTensorModule.assoc R₀ R₀ R R Γ₀ L₀).symm
        ((e₀.baseChange R₀ R N₀ (Γ₀ ⊗[R₀] L₀)) (r ⊗ₜ (γ • f₀ x₀))))) = _
    rw [LinearEquiv.baseChange_tmul, h1, TensorProduct.AlgebraTensorModule.assoc_symm_tmul,
      TensorProduct.AlgebraTensorModule.congr_tmul, IsBaseChange.equiv_tmul, LinearEquiv.refl_apply,
      IsBaseChange.equiv_tmul, smul_assoc]
    rfl
  refine ⟨Φ, ?_, ?_, ?_⟩
  · intro x₀
    have := hΦ 1 1 x₀
    rwa [one_smul, map_one, one_smul, one_smul] at this
  ·
    have key : ∀ (n₀ : N₀) (γ : Γ₀), Φ ((1 : R) ⊗ₜ (γ • n₀)) = ψ γ • Φ ((1 : R) ⊗ₜ n₀) := by
      intro n₀
      induction n₀ using hf₀.inductionOn with
      | zero => intro γ; rw [smul_zero, TensorProduct.tmul_zero, map_zero, smul_zero]
      | tmul x₀ =>
        intro γ
        have h1 := hΦ 1 γ x₀
        have h2 := hΦ 1 1 x₀
        rw [one_smul] at h1
        rw [one_smul, map_one, one_smul, one_smul] at h2
        rw [h1, h2]
      | smul s n hn => intro γ; rw [smul_smul, hn, hn, map_mul, mul_smul]
      | add n₁ n₂ h₁ h₂ => intro γ; rw [smul_add, TensorProduct.tmul_add, map_add, h₁, h₂, TensorProduct.tmul_add, map_add, smul_add]
    intro r γ n₀
    have : r ⊗ₜ[R₀] (γ • n₀) = r • ((1 : R) ⊗ₜ[R₀] (γ • n₀)) := by
      rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [this, LinearEquiv.map_smul, key]
  ·
    intro N' _ _ g g' hgg'
    have key : ∀ (n₀ : N₀) (r : R) (γ : Γ₀), g (r ⊗ₜ (γ • n₀)) = g' (r ⊗ₜ (γ • n₀)) := by
      intro n₀
      induction n₀ using hf₀.inductionOn with
      | zero => intro r γ; rw [smul_zero, TensorProduct.tmul_zero, map_zero, map_zero]
      | tmul x₀ => intro r γ; exact hgg' r γ x₀
      | smul s n hn => intro r γ; rw [smul_smul]; exact hn r (γ * s)
      | add n₁ n₂ h₁ h₂ => intro r γ; rw [smul_add, TensorProduct.tmul_add, map_add, map_add, h₁, h₂]
    apply LinearMap.ext
    intro z
    induction z using TensorProduct.induction_on with
    | zero => rw [map_zero, map_zero]
    | tmul r n₀ => have := key n₀ r 1; rwa [one_smul] at this
    | add a b ha hb => rw [map_add, map_add, ha, hb]

end S_IsBaseChange_exists_linearEquiv_tensor_of_algEquiv_tensor_of_isBaseChange
end P2MW

-- merged from Theorems/Thm_IsBaseChange_exists_linearEquiv_tensor_of_algEquiv_tensor_of_isBaseChange.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v w

theorem IsBaseChange.exists_linearEquiv_tensor_of_algEquiv_tensor_of_isBaseChange
    {R₀ : Type u} [CommRing R₀] {R : Type u} [CommRing R] [Algebra R₀ R]
    {Γ₀ : Type u} [CommRing Γ₀] [Algebra R₀ Γ₀]
    {S : Type u} [CommRing S] [Algebra R₀ S] [Algebra R S] [IsScalarTower R₀ R S]
    (ψ : Γ₀ →ₐ[R₀] S) (θ : Γ₀ ⊗[R₀] R ≃ₐ[R₀] S)
    (hθ₁ : ∀ a : Γ₀, θ (a ⊗ₜ (1 : R)) = ψ a) (hθ₂ : ∀ r : R, θ ((1 : Γ₀) ⊗ₜ r) = algebraMap R S r)
    {L₀ : Type v} [AddCommGroup L₀] [Module R₀ L₀]
    {L : Type v} [AddCommGroup L] [Module R L] (eL : R ⊗[R₀] L₀ ≃ₗ[R] L)
    {N₀ : Type w} [AddCommGroup N₀] [Module R₀ N₀] [Module Γ₀ N₀] [IsScalarTower R₀ Γ₀ N₀]
    (f₀ : L₀ →ₗ[R₀] N₀) (hf₀ : IsBaseChange Γ₀ f₀)
    {N : Type w} [AddCommGroup N] [Module R N] [Module S N] [IsScalarTower R S N]
    (f : L →ₗ[R] N) (hf : IsBaseChange S f) :
    ∃ Φ : R ⊗[R₀] N₀ ≃ₗ[R] N,
      (∀ x₀ : L₀, Φ ((1 : R) ⊗ₜ f₀ x₀) = f (eL ((1 : R) ⊗ₜ x₀))) ∧
      (∀ (r : R) (γ : Γ₀) (n₀ : N₀), Φ (r ⊗ₜ (γ • n₀)) = r • (ψ γ • Φ ((1 : R) ⊗ₜ n₀))) ∧
      (∀ (N' : Type w) [AddCommGroup N'] [Module R N'] (g g' : R ⊗[R₀] N₀ →ₗ[R] N'),
          (∀ (r : R) (γ : Γ₀) (x₀ : L₀), g (r ⊗ₜ (γ • f₀ x₀)) = g' (r ⊗ₜ (γ • f₀ x₀))) → g = g') := by p2m_exact_reverting @_root_.P2MW.S_IsBaseChange_exists_linearEquiv_tensor_of_algEquiv_tensor_of_isBaseChange.solution

end
