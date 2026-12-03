import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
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
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_compositum_isPGroup_and_normal_and_inf_eq_bot_and_exists_generators

set_option autoImplicit false

theorem solution
    (E F L N : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Field L] [NumberField L]
    [Field N] [NumberField N]
    [Algebra E F] [Algebra E L] [Algebra E N] [Algebra F N] [Algebra L N]
    [IsScalarTower E F N] [IsScalarTower E L N] [IsGalois E F] [IsGalois E L] [IsGalois E N]
    (p : ℕ) [Fact p.Prime] (hF : IsPGroup p (F ≃ₐ[E] F)) (hL : IsCyclic (L ≃ₐ[E] L))
    (hdeg : Module.finrank E L = Module.finrank E F)
    (hgen : ∀ σ : N ≃ₐ[E] N, (∀ x : F, σ (algebraMap F N x) = algebraMap F N x) →
      (∀ y : L, σ (algebraMap L N y) = algebraMap L N y) → σ = 1) :
    IsPGroup p (N ≃ₐ[E] N) ∧
    ∃ (_ : ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup.Normal)
      (_ : ((IsScalarTower.toAlgHom E L N).fieldRange).fixingSubgroup.Normal),
      ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup ⊓
          ((IsScalarTower.toAlgHom E L N).fieldRange).fixingSubgroup = ⊥ ∧
      Nat.card ((N ≃ₐ[E] N) ⧸ ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup)
          = Nat.card (F ≃ₐ[E] F) ∧
      (∃ s : (N ≃ₐ[E] N) ⧸ ((IsScalarTower.toAlgHom E L N).fieldRange).fixingSubgroup,
        (∀ g, g ∈ Subgroup.zpowers s) ∧
        orderOf s = Nat.card ((N ≃ₐ[E] N) ⧸ ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup)) ∧
      (∃ t : ↥((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup,
        ∀ g, g ∈ Subgroup.zpowers t) := by
  classical

  let Γ := N ≃ₐ[E] N
  let KF : IntermediateField E N := (IsScalarTower.toAlgHom E F N).fieldRange
  let KL : IntermediateField E N := (IsScalarTower.toAlgHom E L N).fieldRange
  let rF : (N ≃ₐ[E] N) →* (F ≃ₐ[E] F) := AlgEquiv.restrictNormalHom F
  let rL : (N ≃ₐ[E] N) →* (L ≃ₐ[E] L) := AlgEquiv.restrictNormalHom L

  have memF : ∀ σ : N ≃ₐ[E] N, σ ∈ KF.fixingSubgroup ↔ ∀ x : F, σ (algebraMap F N x) = algebraMap F N x := by
    intro σ
    rw [IntermediateField.mem_fixingSubgroup_iff]
    constructor
    · intro h x
      exact h _ (AlgHom.mem_fieldRange.mpr ⟨x, rfl⟩)
    · rintro h _ hy
      obtain ⟨x, rfl⟩ := AlgHom.mem_fieldRange.mp hy
      exact h x
  have memL : ∀ σ : N ≃ₐ[E] N, σ ∈ KL.fixingSubgroup ↔ ∀ y : L, σ (algebraMap L N y) = algebraMap L N y := by
    intro σ
    rw [IntermediateField.mem_fixingSubgroup_iff]
    constructor
    · intro h y
      exact h _ (AlgHom.mem_fieldRange.mpr ⟨y, rfl⟩)
    · rintro h _ hy
      obtain ⟨y, rfl⟩ := AlgHom.mem_fieldRange.mp hy
      exact h y

  have kerF : KF.fixingSubgroup = rF.ker := by
    ext σ
    rw [memF, MonoidHom.mem_ker]
    constructor
    · intro h
      apply AlgEquiv.ext
      intro x
      apply (algebraMap F N).injective
      show algebraMap F N (σ.restrictNormal F x) = algebraMap F N x
      rw [AlgEquiv.restrictNormal_commutes, h x]
    · intro h x
      have hx := AlgEquiv.restrictNormal_commutes σ F x
      have h' : σ.restrictNormal F = 1 := h
      rw [h', AlgEquiv.one_apply] at hx
      exact hx.symm
  have kerL : KL.fixingSubgroup = rL.ker := by
    ext σ
    rw [memL, MonoidHom.mem_ker]
    constructor
    · intro h
      apply AlgEquiv.ext
      intro y
      apply (algebraMap L N).injective
      show algebraMap L N (σ.restrictNormal L y) = algebraMap L N y
      rw [AlgEquiv.restrictNormal_commutes, h y]
    · intro h y
      have hy := AlgEquiv.restrictNormal_commutes σ L y
      have h' : σ.restrictNormal L = 1 := h
      rw [h', AlgEquiv.one_apply] at hy
      exact hy.symm
  have surjF : Function.Surjective rF := AlgEquiv.restrictNormalHom_surjective N
  have surjL : Function.Surjective rL := AlgEquiv.restrictNormalHom_surjective N

  haveI nF : KF.fixingSubgroup.Normal := by rw [kerF]; infer_instance
  haveI nL : KL.fixingSubgroup.Normal := by rw [kerL]; infer_instance

  have eF : (N ≃ₐ[E] N) ⧸ KF.fixingSubgroup ≃* (F ≃ₐ[E] F) :=
    (QuotientGroup.quotientMulEquivOfEq kerF).trans (QuotientGroup.quotientKerEquivOfSurjective rF surjF)
  have eL : (N ≃ₐ[E] N) ⧸ KL.fixingSubgroup ≃* (L ≃ₐ[E] L) :=
    (QuotientGroup.quotientMulEquivOfEq kerL).trans (QuotientGroup.quotientKerEquivOfSurjective rL surjL)

  have hinf : KF.fixingSubgroup ⊓ KL.fixingSubgroup = ⊥ := by
    rw [eq_bot_iff]
    intro σ hσ
    rw [Subgroup.mem_bot]
    exact hgen σ ((memF σ).mp hσ.1) ((memL σ).mp hσ.2)

  have hinj : Function.Injective (rF.prod rL) := by
    intro σ τ h
    have h1 : rF σ = rF τ := congrArg Prod.fst h
    have h2 : rL σ = rL τ := congrArg Prod.snd h
    have hk : σ * τ⁻¹ ∈ KF.fixingSubgroup ⊓ KL.fixingSubgroup := by
      refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
      · rw [kerF, MonoidHom.mem_ker, map_mul, map_inv, h1, mul_inv_cancel]
      · rw [kerL, MonoidHom.mem_ker, map_mul, map_inv, h2, mul_inv_cancel]
    rw [hinf, Subgroup.mem_bot] at hk
    exact mul_inv_eq_one.mp hk
  have cardF : Nat.card (F ≃ₐ[E] F) = Module.finrank E F := IsGalois.card_aut_eq_finrank E F
  have cardL : Nat.card (L ≃ₐ[E] L) = Module.finrank E L := IsGalois.card_aut_eq_finrank E L
  obtain ⟨k, hk⟩ := hF.exists_card_eq
  have hprod : IsPGroup p ((F ≃ₐ[E] F) × (L ≃ₐ[E] L)) :=
    IsPGroup.of_card (n := k + k) (by rw [Nat.card_prod, cardL, hdeg, ← cardF, hk, pow_add])
  have hpΓ : IsPGroup p (N ≃ₐ[E] N) := hprod.of_injective (rF.prod rL) hinj
  refine ⟨hpΓ, ?_⟩
  refine ⟨nF, nL, hinf, ?_, ?_, ?_⟩
  · exact (Nat.card_congr eF.toEquiv)
  ·
    haveI : IsCyclic ((N ≃ₐ[E] N) ⧸ KL.fixingSubgroup) := isCyclic_of_surjective eL.symm eL.symm.surjective
    obtain ⟨s, hs⟩ := IsCyclic.exists_generator (α := (N ≃ₐ[E] N) ⧸ KL.fixingSubgroup)
    refine ⟨s, hs, ?_⟩
    rw [orderOf_eq_card_of_forall_mem_zpowers hs, Nat.card_congr eL.toEquiv, Nat.card_congr eF.toEquiv,
      cardL, cardF, hdeg]
  ·
    haveI : IsCyclic ((N ≃ₐ[E] N) ⧸ KL.fixingSubgroup) := isCyclic_of_surjective eL.symm eL.symm.surjective
    have hinjS : Function.Injective ((QuotientGroup.mk' KL.fixingSubgroup).comp KF.fixingSubgroup.subtype) := by
      intro a b h
      apply Subtype.ext
      have h' : (QuotientGroup.mk' KL.fixingSubgroup) (a : N ≃ₐ[E] N) = (QuotientGroup.mk' KL.fixingSubgroup) b := h
      rw [QuotientGroup.mk'_apply, QuotientGroup.mk'_apply, QuotientGroup.eq] at h'
      have hmem : (a : N ≃ₐ[E] N)⁻¹ * b ∈ KF.fixingSubgroup ⊓ KL.fixingSubgroup :=
        ⟨Subgroup.mul_mem _ (Subgroup.inv_mem _ a.2) b.2, h'⟩
      rw [hinf, Subgroup.mem_bot] at hmem
      exact inv_mul_eq_one.mp hmem
    haveI : IsCyclic ↥KF.fixingSubgroup := isCyclic_of_injective _ hinjS
    exact IsCyclic.exists_generator

end S_NumberField_compositum_isPGroup_and_normal_and_inf_eq_bot_and_exists_generators
end P2MW

-- merged from Theorems/Thm_NumberField_compositum_isPGroup_and_normal_and_inf_eq_bot_and_exists_generators.lean
section
set_option autoImplicit false

theorem NumberField.compositum_isPGroup_and_normal_and_inf_eq_bot_and_exists_generators
    (E F L N : Type) [Field E] [NumberField E] [Field F] [NumberField F] [Field L] [NumberField L]
    [Field N] [NumberField N]
    [Algebra E F] [Algebra E L] [Algebra E N] [Algebra F N] [Algebra L N]
    [IsScalarTower E F N] [IsScalarTower E L N] [IsGalois E F] [IsGalois E L] [IsGalois E N]
    (p : ℕ) [Fact p.Prime] (hF : IsPGroup p (F ≃ₐ[E] F)) (hL : IsCyclic (L ≃ₐ[E] L))
    (hdeg : Module.finrank E L = Module.finrank E F)
    (hgen : ∀ σ : N ≃ₐ[E] N, (∀ x : F, σ (algebraMap F N x) = algebraMap F N x) →
      (∀ y : L, σ (algebraMap L N y) = algebraMap L N y) → σ = 1) :
    IsPGroup p (N ≃ₐ[E] N) ∧
    ∃ (_ : ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup.Normal)
      (_ : ((IsScalarTower.toAlgHom E L N).fieldRange).fixingSubgroup.Normal),
      ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup ⊓
          ((IsScalarTower.toAlgHom E L N).fieldRange).fixingSubgroup = ⊥ ∧
      Nat.card ((N ≃ₐ[E] N) ⧸ ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup)
          = Nat.card (F ≃ₐ[E] F) ∧
      (∃ s : (N ≃ₐ[E] N) ⧸ ((IsScalarTower.toAlgHom E L N).fieldRange).fixingSubgroup,
        (∀ g, g ∈ Subgroup.zpowers s) ∧
        orderOf s = Nat.card ((N ≃ₐ[E] N) ⧸ ((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup)) ∧
      (∃ t : ↥((IsScalarTower.toAlgHom E F N).fieldRange).fixingSubgroup,
        ∀ g, g ∈ Subgroup.zpowers t) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_compositum_isPGroup_and_normal_and_inf_eq_bot_and_exists_generators.solution

end
