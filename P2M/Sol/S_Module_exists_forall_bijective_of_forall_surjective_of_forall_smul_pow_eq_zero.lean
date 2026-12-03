import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.MvPowerSeries.Equiv
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_SemilocalAdicCompletion
import P2M.Util

namespace P2MW.S_Module_exists_forall_bijective_of_forall_surjective_of_forall_smul_pow_eq_zero

set_option autoImplicit false

universe u v

open IsLocalRing

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (ϖ : R) (hϖ : maximalIdeal R = Ideal.span {ϖ})
    (H : ℕ → Type v) [∀ n, AddCommGroup (H n)] [∀ n, Module R (H n)]
    (φ : ∀ n, H n →ₗ[R] H (n + 1)) (hφ : ∀ n, Function.Surjective (φ n))
    (N : ℕ) (hfin : ∀ n, N ≤ n → Module.Finite R (H n))
    (htors : ∀ n, N ≤ n → ∃ k : ℕ, ∀ x : H n, ϖ ^ k • x = 0) :
    ∃ n₀ : ℕ, ∀ n, n₀ ≤ n → Function.Bijective (φ n) := by
  classical
  haveI : IsNoetherianRing R := inferInstance

  have hfl : ∀ n, N ≤ n → Module.length R (H n) ≠ ⊤ := by
    intro n hn
    obtain ⟨k, hk⟩ := htors n hn
    haveI := hfin n hn
    haveI : IsNoetherian R (H n) := inferInstance
    letI : Field (R ⧸ maximalIdeal R) := Ideal.Quotient.field _
    haveI : IsArtinianRing (R ⧸ maximalIdeal R) := inferInstance
    haveI : IsArtinianRing (R ⧸ (maximalIdeal R) ^ k) := Ideal.isArtinianRing_quotient_pow _ k
    haveI : IsArtinian R (H n) := by
      refine isArtinian_of_finite_of_smul_eq_zero ((maximalIdeal R) ^ k) (fun i hi m => ?_)
      rw [hϖ, Ideal.span_singleton_pow, Ideal.mem_span_singleton'] at hi
      obtain ⟨r, rfl⟩ := hi
      rw [mul_smul, hk, smul_zero]
    exact Module.length_ne_top

  set ℓ : ℕ → ℕ := fun i => (Module.length R (H (N + i))).toNat with hℓ
  have hℓcoe : ∀ i, (ℓ i : ℕ∞) = Module.length R (H (N + i)) := fun i => ENat.coe_toNat (hfl _ (Nat.le_add_right N i))
  have hanti : ∀ i, ℓ (i + 1) ≤ ℓ i := by
    intro i
    have h := Module.length_le_of_surjective (φ (N + i)) (hφ (N + i))
    have : (ℓ (i + 1) : ℕ∞) ≤ ℓ i := by
      rw [hℓcoe, hℓcoe, show N + (i + 1) = N + i + 1 from (Nat.add_assoc N i 1).symm]; exact h
    exact_mod_cast this
  have hanti' : ∀ i j, i ≤ j → ℓ j ≤ ℓ i := by
    intro i j hij
    induction hij with
    | refl => exact le_rfl
    | step _ ih => exact (hanti _).trans ih

  obtain ⟨m, hm⟩ : ∃ m, ℓ m = sInf (Set.range ℓ) := by
    have := Nat.sInf_mem (Set.range_nonempty ℓ)
    obtain ⟨m, hm⟩ := this
    exact ⟨m, hm⟩
  have hconst : ∀ i, m ≤ i → ℓ i = ℓ m := by
    intro i hi
    refine le_antisymm (hanti' m i hi) ?_
    rw [hm]; exact Nat.sInf_le ⟨i, rfl⟩
  refine ⟨N + m, fun n hn => ?_⟩
  obtain ⟨i, rfl⟩ : ∃ i, n = N + i := ⟨n - N, by omega⟩
  have hi : m ≤ i := by omega
  refine ⟨?_, hφ (N + i)⟩

  have hlen : Module.length R (H (N + i)) = Module.length R (H (N + i + 1)) := by
    rw [← hℓcoe, show N + i + 1 = N + (i + 1) from Nat.add_assoc N i 1, ← hℓcoe, hconst i hi,
      hconst (i + 1) (by omega)]
  have hex := Module.length_eq_add_of_exact (LinearMap.ker (φ (N + i))).subtype (φ (N + i))
    (Submodule.subtype_injective _) (hφ (N + i)) (LinearMap.exact_subtype_ker_map (φ (N + i)))
  have hker0 : Module.length R (LinearMap.ker (φ (N + i))) = 0 := by
    have hfin := hfl (N + i + 1) (by omega)
    have hKfin : Module.length R (LinearMap.ker (φ (N + i))) ≠ ⊤ :=
      ne_top_of_le_ne_top (hfl (N + i) (by omega))
        (Module.length_le_of_injective (LinearMap.ker (φ (N + i))).subtype (Submodule.subtype_injective _))
    rw [hlen] at hex
    obtain ⟨k, hk⟩ := ENat.ne_top_iff_exists.mp hKfin
    obtain ⟨l, hl⟩ := ENat.ne_top_iff_exists.mp hfin
    rw [← hk, ← hl] at hex
    rw [← hk]
    have : l = k + l := by exact_mod_cast hex
    have : k = 0 := by omega
    simp [this]
  rw [Module.length_eq_zero_iff] at hker0
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro x hx
  have := Subsingleton.elim (⟨x, hx⟩ : LinearMap.ker (φ (N + i))) ⟨0, Submodule.zero_mem _⟩
  exact congrArg Subtype.val this

end S_Module_exists_forall_bijective_of_forall_surjective_of_forall_smul_pow_eq_zero
end P2MW

-- merged from Theorems/Thm_Module_exists_forall_bijective_of_forall_surjective_of_forall_smul_pow_eq_zero.lean
section
attribute [-simp] AdicCompletion.evalₐ_mapₐ AdicCompletion.mapAlgEquivOfBijective_apply AdicCompletion.levelMapₐ_mk AdicCompletion.mapₐ_of AdicCompletion.mapAlgEquiv_symm_apply AdicCompletion.mapAlgEquiv_apply AdicCompletion.evalₐ_ofLevelwiseEquiv AdicCompletion.evalₐ_levelwiseHom AdicCompletion.localizationEquiv_of AdicCompletion.evalₐ_ofLevelwiseEquiv_symm Localization.AtPrime.quotientPowEquiv_mk

set_option autoImplicit false

universe u v

open IsLocalRing

theorem Module.exists_forall_bijective_of_forall_surjective_of_forall_smul_pow_eq_zero
    {R : Type u} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (ϖ : R) (hϖ : maximalIdeal R = Ideal.span {ϖ})
    (H : ℕ → Type v) [∀ n, AddCommGroup (H n)] [∀ n, Module R (H n)]
    (φ : ∀ n, H n →ₗ[R] H (n + 1)) (hφ : ∀ n, Function.Surjective (φ n))
    (N : ℕ) (hfin : ∀ n, N ≤ n → Module.Finite R (H n))
    (htors : ∀ n, N ≤ n → ∃ k : ℕ, ∀ x : H n, ϖ ^ k • x = 0) :
    ∃ n₀ : ℕ, ∀ n, n₀ ≤ n → Function.Bijective (φ n) := by p2m_exact_reverting @_root_.P2MW.S_Module_exists_forall_bijective_of_forall_surjective_of_forall_smul_pow_eq_zero.solution

end
