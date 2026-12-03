import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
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
import P2M.Util

namespace P2MW.S_KummerTheory_isGalois_and_commute_and_pow_eq_one_of_isSplittingField_prod_X_pow_sub_C

set_option autoImplicit false

theorem solution
    (K L : Type*) [Field K] [Field L] [Algebra K L] {n : ℕ} (hμ : (primitiveRoots n K).Nonempty)
    (S : Finset Kˣ) [Polynomial.IsSplittingField K L (∏ u ∈ S, (Polynomial.X ^ n - Polynomial.C ((u : Kˣ) : K)))] :
    IsGalois K L ∧ (∀ σ τ : L ≃ₐ[K] L, σ * τ = τ * σ) ∧ ∀ σ : L ≃ₐ[K] L, σ ^ n = 1 := by
  classical
  obtain ⟨ζ, hζmem⟩ := hμ
  have hnpos : 0 < n := Nat.pos_of_ne_zero (by rintro rfl; simp at hζmem)
  have hζ : IsPrimitiveRoot ζ n := (mem_primitiveRoots hnpos).1 hζmem
  haveI : NeZero n := ⟨hnpos.ne'⟩
  have hnK : (n : K) ≠ 0 := (IsPrimitiveRoot.neZero' hζ).ne
  set f : Polynomial K := ∏ u ∈ S, (Polynomial.X ^ n - Polynomial.C ((u : Kˣ) : K)) with hf
  have hζL : IsPrimitiveRoot (algebraMap K L ζ) n := hζ.map_of_injective (algebraMap K L).injective

  have hsep : f.Separable := by
    rw [hf]
    refine Polynomial.separable_prod' ?_ ?_
    · intro u _ v _ huv
      have hvu : (v : K) - u ≠ 0 := sub_ne_zero.2 (fun h => huv (Units.ext h).symm)
      refine ⟨Polynomial.C ((v : K) - u)⁻¹, -Polynomial.C ((v : K) - u)⁻¹, ?_⟩
      calc Polynomial.C ((v : K) - u)⁻¹ * (Polynomial.X ^ n - Polynomial.C ((u : Kˣ) : K))
            + -Polynomial.C ((v : K) - u)⁻¹ * (Polynomial.X ^ n - Polynomial.C ((v : Kˣ) : K))
          = Polynomial.C ((v : K) - u)⁻¹ * (Polynomial.C (v : K) - Polynomial.C (u : K)) := by ring
        _ = 1 := by rw [← Polynomial.C_sub, ← Polynomial.C_mul, inv_mul_cancel₀ hvu, Polynomial.C_1]
    · intro u _
      exact Polynomial.separable_X_pow_sub_C (u : K) hnK u.ne_zero
  have hGal : IsGalois K L := IsGalois.of_separable_splitting_field hsep

  have hroots : ∀ (σ : L ≃ₐ[K] L), ∀ α ∈ f.rootSet L, ∃ i : ℕ, σ α = (algebraMap K L ζ) ^ i * α := by
    intro σ α hα
    rw [Polynomial.mem_rootSet] at hα
    obtain ⟨-, hα⟩ := hα
    rw [hf, map_prod, Finset.prod_eq_zero_iff] at hα
    obtain ⟨u, hu, hαu⟩ := hα
    have hαn : α ^ n = algebraMap K L (u : K) := by
      rw [← sub_eq_zero]
      simpa using hαu
    have hβ : (σ α) ^ n = algebraMap K L (u : K) := by rw [← map_pow, hαn, AlgEquiv.commutes]
    have hmem : σ α ∈ Polynomial.nthRoots n (algebraMap K L (u : K)) :=
      (Polynomial.mem_nthRoots hnpos).2 hβ
    rw [hζL.nthRoots_eq hαn, Multiset.mem_map] at hmem
    obtain ⟨i, -, hi⟩ := hmem
    exact ⟨i, hi.symm⟩
  have hadj := Polynomial.IsSplittingField.adjoin_rootSet L f
  have hfix : ∀ (σ : L ≃ₐ[K] L) (i : ℕ), σ ((algebraMap K L ζ) ^ i) = (algebraMap K L ζ) ^ i :=
    fun σ i => by rw [map_pow, AlgEquiv.commutes]
  refine ⟨hGal, ?_, ?_⟩
  · intro σ τ
    apply AlgEquiv.ext
    intro x
    have key : ((σ * τ : L ≃ₐ[K] L) : L →ₐ[K] L) = ((τ * σ : L ≃ₐ[K] L) : L →ₐ[K] L) := by
      apply AlgHom.ext_of_adjoin_eq_top hadj
      intro α hα
      obtain ⟨i, hi⟩ := hroots σ α hα
      obtain ⟨j, hj⟩ := hroots τ α hα
      change (σ * τ) α = (τ * σ) α
      rw [AlgEquiv.mul_apply, AlgEquiv.mul_apply, hj, map_mul, hi, hfix, map_mul, hj, hfix]
      ring
    exact DFunLike.congr_fun key x
  · intro σ
    apply AlgEquiv.ext
    intro x
    have key : ((σ ^ n : L ≃ₐ[K] L) : L →ₐ[K] L) = AlgHom.id K L := by
      apply AlgHom.ext_of_adjoin_eq_top hadj
      intro α hα
      obtain ⟨i, hi⟩ := hroots σ α hα
      have hk : ∀ k : ℕ, (σ ^ k) α = (algebraMap K L ζ) ^ (i * k) * α := by
        intro k
        induction k with
        | zero => simp
        | succ k ih =>
          rw [pow_succ, AlgEquiv.mul_apply, hi, map_mul, hfix, ih, ← mul_assoc, ← pow_add,
            show i + i * k = i * (k + 1) by ring]
      change (σ ^ n) α = α
      rw [hk n, mul_comm i n, pow_mul, hζL.pow_eq_one, one_pow, one_mul]
    exact DFunLike.congr_fun key x

end S_KummerTheory_isGalois_and_commute_and_pow_eq_one_of_isSplittingField_prod_X_pow_sub_C
end P2MW

-- merged from Theorems/Thm_KummerTheory_isGalois_and_commute_and_pow_eq_one_of_isSplittingField_prod_X_pow_sub_C.lean
section
set_option autoImplicit false
theorem KummerTheory.isGalois_and_commute_and_pow_eq_one_of_isSplittingField_prod_X_pow_sub_C
    (K L : Type*) [Field K] [Field L] [Algebra K L] {n : ℕ} (hμ : (primitiveRoots n K).Nonempty)
    (S : Finset Kˣ) [Polynomial.IsSplittingField K L (∏ u ∈ S, (Polynomial.X ^ n - Polynomial.C ((u : Kˣ) : K)))] :
    IsGalois K L ∧ (∀ σ τ : L ≃ₐ[K] L, σ * τ = τ * σ) ∧ ∀ σ : L ≃ₐ[K] L, σ ^ n = 1 := by p2m_exact_reverting @_root_.P2MW.S_KummerTheory_isGalois_and_commute_and_pow_eq_one_of_isSplittingField_prod_X_pow_sub_C.solution

end
