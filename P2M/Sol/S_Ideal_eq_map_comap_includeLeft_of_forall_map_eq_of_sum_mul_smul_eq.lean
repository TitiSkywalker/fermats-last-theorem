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
import Mathlib.CategoryTheory.Limits.Sifted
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
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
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
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_eq_map_comap_includeLeft_of_forall_map_eq_of_sum_mul_smul_eq

set_option autoImplicit false

open scoped TensorProduct

namespace GaloisIdealDescent

variable {W W' : Type*} [CommRing W] [CommRing W'] [Algebra W W']
  {Γ : Type*} [Group Γ] [Fintype Γ] [MulSemiringAction Γ W'] [SMulCommClass Γ W W']
  (S : Type*) [CommRing S] [Algebra W S]

private noncomputable def g (γ : Γ) : S ⊗[W] W' →ₐ[S] S ⊗[W] W' :=
  Algebra.TensorProduct.map (AlgHom.id S S) (MulSemiringAction.toAlgHom W W' γ)

omit [Fintype Γ] in
private theorem g_tmul (γ : Γ) (a : S) (w : W') : g S γ (a ⊗ₜ[W] w) = a ⊗ₜ[W] (γ • w) := by
  simp [g, Algebra.TensorProduct.map_tmul]

private noncomputable def Tr (m : S ⊗[W] W') : S ⊗[W] W' := ∑ γ : Γ, g S γ m

private theorem Tr_add (m₁ m₂ : S ⊗[W] W') : Tr (Γ := Γ) S (m₁ + m₂) = Tr (Γ := Γ) S m₁ + Tr (Γ := Γ) S m₂ := by
  simp [Tr, map_add, Finset.sum_add_distrib]

private theorem Tr_zero : Tr (Γ := Γ) S (0 : S ⊗[W] W') = 0 := by simp [Tr]

private theorem Tr_tmul (a : S) (w : W') : Tr (Γ := Γ) S (a ⊗ₜ[W] w) = a ⊗ₜ[W] (∑ γ : Γ, γ • w) := by
  simp [Tr, g_tmul, TensorProduct.tmul_sum]

private theorem smul_sum_smul (δ : Γ) (w : W') : δ • (∑ γ : Γ, γ • w) = ∑ γ : Γ, γ • w := by
  rw [Finset.smul_sum]
  simp_rw [smul_smul]
  exact Fintype.sum_equiv (Equiv.mulLeft δ) _ _ (fun γ => rfl)

private theorem Tr_mem_range
    (hinv : ∀ w' : W', (∀ γ : Γ, γ • w' = w') → w' ∈ Set.range (algebraMap W W'))
    (m : S ⊗[W] W') :
    ∃ s : S, Tr (Γ := Γ) S m = (Algebra.TensorProduct.includeLeftRingHom : S →+* S ⊗[W] W') s := by
  induction m using TensorProduct.induction_on with
  | zero => exact ⟨0, by rw [Tr_zero, map_zero]⟩
  | tmul a w =>
    obtain ⟨c, hc⟩ := hinv (∑ γ : Γ, γ • w) (fun δ => smul_sum_smul δ w)
    refine ⟨c • a, ?_⟩
    rw [Tr_tmul, ← hc, Algebra.algebraMap_eq_smul_one, ← TensorProduct.smul_tmul,
      Algebra.TensorProduct.includeLeftRingHom_apply]
  | add m₁ m₂ h₁ h₂ =>
    obtain ⟨s₁, hs₁⟩ := h₁
    obtain ⟨s₂, hs₂⟩ := h₂
    exact ⟨s₁ + s₂, by rw [Tr_add, hs₁, hs₂, map_add]⟩

omit [Fintype Γ] in

private theorem g_one (m : S ⊗[W] W') : g S (1 : Γ) m = m := by
  induction m using TensorProduct.induction_on with
  | zero => simp
  | tmul a w => rw [g_tmul, one_smul]
  | add m₁ m₂ h₁ h₂ => rw [map_add, h₁, h₂]

private theorem eq_sum_mul_Tr [DecidableEq Γ] {n : ℕ} (x y : Fin n → W')
    (hxy : ∀ γ : Γ, ∑ i, x i * γ • y i = if γ = 1 then 1 else 0) (m : S ⊗[W] W') :
    m = ∑ i, ((1 : S) ⊗ₜ[W] x i) * Tr (Γ := Γ) S (((1 : S) ⊗ₜ[W] y i) * m) := by
  have key : ∀ γ : Γ, ∑ i, ((1 : S) ⊗ₜ[W] x i) * g S γ (((1 : S) ⊗ₜ[W] y i) * m) =
      (if γ = 1 then 1 else 0 : S ⊗[W] W') * g S γ m := by
    intro γ
    have h1 : ∀ i, ((1 : S) ⊗ₜ[W] x i) * g S γ (((1 : S) ⊗ₜ[W] y i) * m) =
        ((1 : S) ⊗ₜ[W] (x i * γ • y i)) * g S γ m := by
      intro i
      rw [map_mul, g_tmul, ← mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, one_mul]
    simp_rw [h1]
    rw [← Finset.sum_mul, ← TensorProduct.tmul_sum, hxy γ]
    split_ifs with h
    · rw [Algebra.TensorProduct.one_def]
    · rw [TensorProduct.tmul_zero]
  calc m = g S (1 : Γ) m := (g_one S m).symm
    _ = ∑ γ : Γ, (if γ = 1 then 1 else 0 : S ⊗[W] W') * g S γ m := by
        rw [Finset.sum_eq_single (1 : Γ)]
        · simp
        · intro γ _ hγ
          simp [hγ]
        · intro h
          exact absurd (Finset.mem_univ _) h
    _ = ∑ γ : Γ, ∑ i, ((1 : S) ⊗ₜ[W] x i) * g S γ (((1 : S) ⊗ₜ[W] y i) * m) := by
        simp_rw [key]
    _ = ∑ i, ((1 : S) ⊗ₜ[W] x i) * Tr (Γ := Γ) S (((1 : S) ⊗ₜ[W] y i) * m) := by
        rw [Finset.sum_comm]
        simp_rw [Tr, Finset.mul_sum]

end GaloisIdealDescent

open GaloisIdealDescent in
theorem solution
    {W W' : Type*} [CommRing W] [CommRing W'] [Algebra W W']
    {Γ : Type*} [Group Γ] [Fintype Γ] [DecidableEq Γ] [MulSemiringAction Γ W'] [SMulCommClass Γ W W']
    (hinv : ∀ w' : W', (∀ γ : Γ, γ • w' = w') → w' ∈ Set.range (algebraMap W W'))
    {n : ℕ} (x y : Fin n → W') (hxy : ∀ γ : Γ, ∑ i, x i * γ • y i = if γ = 1 then 1 else 0)
    (S : Type*) [CommRing S] [Algebra W S]
    (J' : Ideal (S ⊗[W] W'))
    (hstab : ∀ γ : Γ, J'.map (Algebra.TensorProduct.map (AlgHom.id S S) (MulSemiringAction.toAlgHom W W' γ)) = J') :
    J' = (J'.comap (Algebra.TensorProduct.includeLeftRingHom : S →+* S ⊗[W] W')).map
      (Algebra.TensorProduct.includeLeftRingHom : S →+* S ⊗[W] W') := by
  classical
  refine le_antisymm ?_ Ideal.map_comap_le
  intro m hm

  have hstab' : ∀ γ : Γ, ∀ m' ∈ J', g S γ m' ∈ J' := by
    intro γ m' hm'
    have := Ideal.mem_map_of_mem (Algebra.TensorProduct.map (AlgHom.id S S) (MulSemiringAction.toAlgHom W W' γ)) hm'
    rwa [hstab γ] at this
  rw [eq_sum_mul_Tr S x y hxy m]
  refine Ideal.sum_mem _ fun i _ => Ideal.mul_mem_left _ _ ?_
  have hJ : Tr (Γ := Γ) S (((1 : S) ⊗ₜ[W] y i) * m) ∈ J' :=
    Ideal.sum_mem _ fun γ _ => hstab' γ _ (J'.mul_mem_left _ hm)
  obtain ⟨s, hs⟩ := Tr_mem_range S hinv (((1 : S) ⊗ₜ[W] y i) * m)
  rw [hs] at hJ ⊢
  exact Ideal.mem_map_of_mem _ (Ideal.mem_comap.mpr hJ)

end S_Ideal_eq_map_comap_includeLeft_of_forall_map_eq_of_sum_mul_smul_eq
end P2MW

-- merged from Theorems/Thm_Ideal_eq_map_comap_includeLeft_of_forall_map_eq_of_sum_mul_smul_eq.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem Ideal.eq_map_comap_includeLeft_of_forall_map_eq_of_sum_mul_smul_eq
    {W W' : Type*} [CommRing W] [CommRing W'] [Algebra W W']
    {Γ : Type*} [Group Γ] [Fintype Γ] [DecidableEq Γ] [MulSemiringAction Γ W'] [SMulCommClass Γ W W']
    (hinv : ∀ w' : W', (∀ γ : Γ, γ • w' = w') → w' ∈ Set.range (algebraMap W W'))
    {n : ℕ} (x y : Fin n → W') (hxy : ∀ γ : Γ, ∑ i, x i * γ • y i = if γ = 1 then 1 else 0)
    (S : Type*) [CommRing S] [Algebra W S]
    (J' : Ideal (S ⊗[W] W'))
    (hstab : ∀ γ : Γ, J'.map (Algebra.TensorProduct.map (AlgHom.id S S) (MulSemiringAction.toAlgHom W W' γ)) = J') :
    J' = (J'.comap (Algebra.TensorProduct.includeLeftRingHom : S →+* S ⊗[W] W')).map
      (Algebra.TensorProduct.includeLeftRingHom : S →+* S ⊗[W] W') := by p2m_exact_reverting @_root_.P2MW.S_Ideal_eq_map_comap_includeLeft_of_forall_map_eq_of_sum_mul_smul_eq.solution

end
