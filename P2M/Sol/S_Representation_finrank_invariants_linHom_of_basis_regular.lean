import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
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
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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

namespace P2MW.S_Representation_finrank_invariants_linHom_of_basis_regular

set_option autoImplicit false
universe u
open Module
open scoped IntermediateField Pointwise

set_option maxHeartbeats 1600000 in
theorem solution
    {k : Type*} [Field k] {Δ : Type*} [Group Δ] [Fintype Δ]
    {V : Type*} [AddCommGroup V] [Module k V] [FiniteDimensional k V] (N : Representation k Δ V)
    {VR : Type*} [AddCommGroup VR] [Module k VR] (R : Representation k Δ VR)
    {ι : Type*} [Fintype ι] (b : Module.Basis (Δ × ι) k VR)
    (hb : ∀ (d e : Δ) (i : ι), R d (b (e, i)) = b (d * e, i)) :
    finrank k (N.linHom R).invariants = Fintype.card ι * finrank k V := by
  classical

  have hmem : ∀ φ : V →ₗ[k] VR, φ ∈ (N.linHom R).invariants ↔ ∀ (g : Δ) (v : V), φ (N g v) = R g (φ v) := by
    intro φ
    rw [Representation.mem_invariants]
    constructor
    · intro h g v
      have := LinearMap.congr_fun (h g) (N g v)
      simp only [Representation.linHom_apply, LinearMap.coe_comp, Function.comp_apply] at this
      rw [← this, ← Module.End.mul_apply, ← map_mul, inv_mul_cancel, map_one, Module.End.one_apply]
    · intro h g
      apply LinearMap.ext
      intro v
      simp only [Representation.linHom_apply, LinearMap.coe_comp, Function.comp_apply]
      rw [h, ← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply]

  have hcoord : ∀ (δ : Δ) (i : ι) (w : VR), b.coord (1, i) (R δ⁻¹ w) = b.repr w (δ, i) := by
    intro δ i
    suffices h : b.coord (1, i) ∘ₗ R δ⁻¹ = b.coord (δ, i) from fun w => LinearMap.congr_fun h w
    apply b.ext
    rintro ⟨e, j⟩
    simp only [LinearMap.coe_comp, Function.comp_apply, hb, Module.Basis.coord_apply, Module.Basis.repr_self,
      Finsupp.single_apply, Prod.mk.injEq]
    by_cases h : e = δ ∧ j = i
    · obtain ⟨rfl, rfl⟩ := h
      simp
    · rw [if_neg, if_neg h]
      rintro ⟨h1, h2⟩
      apply h
      refine ⟨?_, h2⟩
      have := congrArg (fun x => δ * x) h1
      simpa using this

  let ψ : (ι → Module.Dual k V) → (V →ₗ[k] VR) := fun lam =>
    ∑ δ : Δ, ∑ i : ι, (LinearMap.toSpanSingleton k VR (b (δ, i))) ∘ₗ lam i ∘ₗ N δ⁻¹
  have hψ_apply : ∀ lam v, ψ lam v = ∑ δ : Δ, ∑ i : ι, lam i (N δ⁻¹ v) • b (δ, i) := by
    intro lam v
    simp [ψ, LinearMap.sum_apply]
  have hψ_mem : ∀ lam, ψ lam ∈ (N.linHom R).invariants := by
    intro lam
    rw [hmem]
    intro g v
    rw [hψ_apply, hψ_apply, map_sum]
    simp only [map_sum, map_smul, hb]
    rw [← Equiv.sum_comp (Equiv.mulLeft g)]
    refine Finset.sum_congr rfl fun δ _ => Finset.sum_congr rfl fun i _ => ?_
    simp only [Equiv.coe_mulLeft, mul_inv_rev]
    rw [← Module.End.mul_apply, ← map_mul, mul_assoc, inv_mul_cancel, mul_one]
  let e : (N.linHom R).invariants ≃ₗ[k] (ι → Module.Dual k V) :=
    { toFun := fun φ i => b.coord (1, i) ∘ₗ (φ : V →ₗ[k] VR)
      map_add' := fun _ _ => by
        funext i
        rw [Submodule.coe_add, LinearMap.comp_add]
        rfl
      map_smul' := fun _ _ => by
        funext i
        rw [Submodule.coe_smul, LinearMap.comp_smul, RingHom.id_apply]
        rfl
      invFun := fun lam => ⟨ψ lam, hψ_mem lam⟩
      left_inv := fun φ => by
        apply Subtype.ext
        apply LinearMap.ext
        intro v
        show ψ (fun i => b.coord (1, i) ∘ₗ (φ : V →ₗ[k] VR)) v = (φ : V →ₗ[k] VR) v
        rw [hψ_apply]
        simp only [LinearMap.coe_comp, Function.comp_apply]
        have hφ := (hmem _).mp φ.2
        simp only [hφ, hcoord]
        have hsum := b.sum_repr ((φ : V →ₗ[k] VR) v)
        rw [Fintype.sum_prod_type] at hsum
        exact hsum
      right_inv := fun lam => by
        funext j
        apply LinearMap.ext
        intro v
        show b.coord (1, j) (ψ lam v) = lam j v
        rw [hψ_apply, map_sum, Finset.sum_eq_single (1 : Δ)]
        · rw [map_sum, Finset.sum_eq_single j]
          · simp
          · intro i _ hij
            simp [hij]
          · intro h; exact absurd (Finset.mem_univ j) h
        · intro δ _ hδ
          rw [map_sum]
          apply Finset.sum_eq_zero
          intro i _
          simp [hδ]
        · intro h; exact absurd (Finset.mem_univ (1 : Δ)) h }
  rw [LinearEquiv.finrank_eq e, Module.finrank_pi_fintype, Finset.sum_const, Finset.card_univ, smul_eq_mul,
    Subspace.dual_finrank_eq]

end S_Representation_finrank_invariants_linHom_of_basis_regular
end P2MW

-- merged from Theorems/Thm_Representation_finrank_invariants_linHom_of_basis_regular.lean
section
set_option autoImplicit false
universe u
open Module
theorem Representation.finrank_invariants_linHom_of_basis_regular
    {k : Type*} [Field k] {Δ : Type*} [Group Δ] [Fintype Δ]
    {V : Type*} [AddCommGroup V] [Module k V] [FiniteDimensional k V] (N : Representation k Δ V)
    {VR : Type*} [AddCommGroup VR] [Module k VR] (R : Representation k Δ VR)
    {ι : Type*} [Fintype ι] (b : Module.Basis (Δ × ι) k VR)
    (hb : ∀ (d e : Δ) (i : ι), R d (b (e, i)) = b (d * e, i)) :
    finrank k (N.linHom R).invariants = Fintype.card ι * finrank k V := by p2m_exact_reverting @_root_.P2MW.S_Representation_finrank_invariants_linHom_of_basis_regular.solution

end
